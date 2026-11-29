package servers

# リソースの上限
limits.cpu := 2

limits.memory := "4Gi"

# チームごとの担当サーバー名
names_by_team[team.name] contains name if {
	some team in input.teams
	some name in team.servers
}
