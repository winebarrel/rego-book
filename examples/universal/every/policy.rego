package servers

any_tls if {
	some server in input.servers
	server.tls
}

all_tls if {
	every server in input.servers {
		server.tls
	}
}
