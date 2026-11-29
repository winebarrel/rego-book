package servers

# 本番環境のサーバーの名前
prod_names contains server.name if {
	some server in input.servers
	server.env == "prod"
}

# 開発環境のサーバーの名前
dev_names contains server.name if {
	some server in input.servers
	server.env == "dev"
}

# サーバーが使っているポート
open_ports contains port if {
	some server in input.servers
	some port in server.ports
}

# 踏み台サーバーの SSH のポート
open_ports contains 22
