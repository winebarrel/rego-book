package access

# ユーザーが利用停止されているか
suspended if {
	input.user.suspended
}

# 利用停止されていない管理者なら許可する
allow if {
	input.user.role == "admin"
	not suspended
}
