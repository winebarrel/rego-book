package servers

# サーバーが使っている環境
envs := {server.env | some server in input.servers}

# いずれかのサーバーが使っているポート
all_ports := {port |
	some server in input.servers
	some port in server.ports
}
