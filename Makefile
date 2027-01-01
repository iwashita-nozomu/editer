ci:
	cmake -S . -B build/cpp/dev -DBUILD_TESTING=ON
	cmake --build build/cpp/dev
	ctest --test-dir build/cpp/dev --output-on-failure

ci-quick: ci

# 旧CIジョブ用の互換名。専用の規約ゲートは廃止済み。
agent-canon-pr-check fresh-clone-check:
	@echo "廃止済みの旧AgentCanonチェック"

.PHONY: ci ci-quick agent-canon-pr-check fresh-clone-check
.PHONY: docker-build-check docker-build-check-host-docker docker-run devcontainer-render docker-shell docker-jupyter docker-codex docker-codex-host-docker

# Docker イメージ build 可否の確認
docker-build-check:
	bash tools/ci/check_docker_build.sh --pack docker/packs/default.toml

# Docker socket を mount した build smoke check
docker-build-check-host-docker:
	bash tools/ci/check_docker_build.sh --pack docker/packs/default-host-docker.toml

# 任意 program を canonical container で実行
docker-run:
	python3 tools/ci/run_repo_program.py $(ARGS)

# devcontainer compose を canonical pack から生成
devcontainer-render:
	python3 tools/ci/render_devcontainer_compose.py --pack docker/packs/default.toml --output .devcontainer/docker-compose.generated.yml

# 既定 pack の shell を起動
docker-shell:
	python3 tools/ci/run_in_repo_container.py --pack docker/packs/default.toml --shell-session --tty

# canonical container で JupyterLab を起動
docker-jupyter:
	python3 tools/ci/run_in_repo_container.py --pack docker/packs/default.toml --keep-image --port $${JUPYTER_HOST_PORT:-8888}:8888 -- jupyter lab --ip=0.0.0.0 --port=8888 --no-browser --allow-root --ServerApp.token="$${JUPYTER_TOKEN:-project-template}"

# nested Codex を既定 pack で起動
docker-codex:
	python3 tools/ci/run_codex_in_repo_container.py

# nested Codex を host Docker socket 付き pack で起動
docker-codex-host-docker:
	python3 tools/ci/run_codex_in_repo_container.py --profile host-docker
