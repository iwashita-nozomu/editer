# Mado / editer

C++エディタ／ターミナルのプロトタイプ。設計・仕様は `documents/mado_*.md`、実装は `src/`、製品テストは `tests/cpp/prototype/`。

`make ci` でCMakeビルドとCTestを実行する。

再現は実際の版・設定・コマンド・入力の識別情報を記録する。不要な前提検査や分割ログを必須としない。

> 旧テンプレートの説明はGit履歴に保存されている。通常CIはリポジトリ固有の検証のみとし、共通運用ゲートは実行しない。

[旧運用監査記録](documents/legacy-agent-audit.md)（履歴のみ）。

- [エディタ設計](documents/mado_editor_backend_design.md)
- [端末アーキテクチャ](documents/mado_terminal_architecture.md)
- [コマンド](documents/mado_command_list.md)
