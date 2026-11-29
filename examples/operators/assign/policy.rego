package profile

# 住所（カンマ区切り）の 2 番目の要素
city := c if {
	[_, c, _] := split(input.address, ",")
}

# ユーザーの名前と役割
name_and_role := [n, r] if {
	{"name": n, "role": r} := input.user
}

name_only := n if {
	{"name": n} := input.user
}
