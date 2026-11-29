package access

import future.keywords.not

# 読み取りのメソッド
read_methods := ["GET", "HEAD"]

# 読み取りの要求か
is_read if {
	input.method in read_methods
}

# 想定していない役割か
is_unknown_role if {
	not input.user.role in {"admin", "developer"}
}

# 読み取りの要求か（true か false を返す）
is_read_value := input.method in read_methods
