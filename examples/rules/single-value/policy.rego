package servers

limit := 10

# サーバーの数
server_count := count(input.servers)

# 本番環境のサーバーがあるか
has_prod if {
	some server in input.servers
	server.env == "prod"
}

# ステージング環境のサーバーの名前
staging_name := server.name if {
	some server in input.servers
	server.env == "staging"
}

# 開発環境のサーバーの名前
dev_name := server.name if {
	some server in input.servers
	server.env == "dev"
}

# 本番環境のサーバーがあれば、その環境名
prod_env := server.env if {
	some server in input.servers
	server.env == "prod"
}
