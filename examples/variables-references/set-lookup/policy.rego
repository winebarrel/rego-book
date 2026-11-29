package access

# 管理者のユーザー
admins := {"alice", "bob"}

# 入力のユーザーが管理者か
is_admin if {
	admins[input.user]
}

# ユーザーと、許可された操作の組
grants := {
	["alice", "read"],
	["bob", "write"],
}

# ユーザーに、その操作が許可されているか
allow if {
	grants[[input.user, input.action]]
}

# ユーザーに、何かの操作が許可されているか
has_any_grant if {
	grants[[input.user, _]]
}
