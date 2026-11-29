package without_import

# サーバー名が web- で始まらないか
not_web if {
	not startswith(input.server.name, "web-")
}
