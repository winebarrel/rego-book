package servers

prod_name := server.name if {
	some server in input.servers
	server.env == "prod"
}
