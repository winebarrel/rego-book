package naming

name := "web-server"

# 表示用に大文字にした名前
display_name := upper(name)

# 名前が web- で始まるか
is_web if {
	startswith(name, "web-")
}

# 名前が db- で始まるか
is_db if {
	startswith(name, "db-")
}
