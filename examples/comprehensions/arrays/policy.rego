package servers

# すべてのサーバーの名前
names := [server.name | some server in input.servers]

# 本番環境のサーバーの名前
prod_names := [server.name |
	some server in input.servers
	server.env == "prod"
]

# ステージング環境のサーバーの名前
staging_names := [server.name | some server in input.servers; server.env == "staging"]

# 開発環境のサーバーの名前
dev_names := [server.name | some server in input.servers; server.env == "dev"]

# 開発環境のサーバーがあるか
has_dev if {
	count(dev_names) > 0
}
