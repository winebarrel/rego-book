package servers

# ステージング環境のサーバーがあるか
has_staging if {
	some server in input.servers
	server.env == "staging"
}

# 先頭のサーバーが web-1 か
first_is_web_1 if {
	some i, server in input.servers
	i == 0
	server.name == "web-1"
}
