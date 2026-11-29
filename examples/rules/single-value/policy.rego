package servers

limit := 10

server_count := count(input.servers)

has_prod if {
	some server in input.servers
	server.env == "prod"
}

staging_name := server.name if {
	some server in input.servers
	server.env == "staging"
}

dev_name := server.name if {
	some server in input.servers
	server.env == "dev"
}

prod_env := server.env if {
	some server in input.servers
	server.env == "prod"
}
