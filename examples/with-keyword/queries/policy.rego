package access

import data.roles

# 役割に書き込みの権限があれば許可する
allow if {
	"write" in roles[input.user.role]
}
