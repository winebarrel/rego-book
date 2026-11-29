package servers

# いずれかのチームが担当しているサーバー
owned contains name if {
	some team in input.teams
	some name in team.servers
}

# どのチームも担当していないサーバー
unowned contains server.name if {
	some server in input.servers
	not owned[server.name]
}
