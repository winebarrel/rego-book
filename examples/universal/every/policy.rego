package servers

# TLS のサーバーが 1 台でもあるか
any_tls if {
	some server in input.servers
	server.tls
}

# すべてのサーバーが TLS か
all_tls if {
	every server in input.servers {
		server.tls
	}
}
