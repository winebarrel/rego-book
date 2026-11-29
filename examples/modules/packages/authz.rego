package app.authz

# 管理者なら許可する
allow if {
	data.app.common.is_admin
}
