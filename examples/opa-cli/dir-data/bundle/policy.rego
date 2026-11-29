package access

import data.roles

# 役割に書き込みの権限があるか
can_write(role) if {
	"write" in roles[role]
}
