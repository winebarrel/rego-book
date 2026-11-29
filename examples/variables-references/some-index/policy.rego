package servers

# ステージング環境のサーバーがあるか
has_staging if {
	some i
	input.servers[i].env == "staging"
}

# 開発環境のサーバーがあるか
has_dev if {
	input.servers[_].env == "dev"
}
