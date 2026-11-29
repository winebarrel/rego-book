package access

import data.roles

# 役割に書き込みの権限があれば許可する
allow if {
	"write" in roles[input.user.role]
}

# 管理者なら書き込めるか
admin_can_write if {
	allow with input as {"user": {"role": "admin"}}
}

# 閲覧者なら書き込めるか
viewer_can_write if {
	allow with input.user.role as "viewer"
}
