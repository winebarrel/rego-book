package app.authz

import data.app.common
import data.app.common as shared
import data.roles
import input.user

# 管理者なら許可する
allow if {
	common.is_admin
}

# allow と同じ判定を、別名でインポートしたパッケージで書いたもの
allow_by_alias if {
	shared.is_admin
}

name := user.name

# ユーザーの役割に与えられた権限
permissions := roles[user.role]
