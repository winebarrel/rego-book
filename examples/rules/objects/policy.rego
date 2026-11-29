package servers

# サーバー名ごとのポート
ports_by_name[server.name] := server.ports if {
	some server in input.servers
}

# 踏み台サーバーのポート
ports_by_name["bastion"] := [22]
