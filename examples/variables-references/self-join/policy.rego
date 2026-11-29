package servers

# 同じ名前のサーバーが複数あるか
duplicate_name if {
	some i, a in input.servers
	some j, b in input.servers
	i != j
	a.name == b.name
}
