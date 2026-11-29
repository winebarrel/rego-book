package servers

# 443 番ポートを使う本番環境のサーバーがあるか
prod_https if {
	some server in input.servers
	server.env == "prod"
	some port in server.ports
	port == 443
}

# db-1 を担当するチームの名前
db_owner := team.name if {
	some team in input.teams
	some name in team.servers
	name == "db-1"
}
