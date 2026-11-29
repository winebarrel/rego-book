package access

# 管理者なら許可する
allow if {
	print("role:", input.user.role)
	input.user.role == "admin"
}
