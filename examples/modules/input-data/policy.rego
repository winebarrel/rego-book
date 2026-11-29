package app.authz

import data.roles

# ユーザーの役割に与えられた権限
permissions := roles[input.user.role]

# ユーザーの役割がデータに登録されているか
is_known_role if {
	roles[input.user.role]
}
