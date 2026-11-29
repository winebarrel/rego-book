package servers

# TLS でないサーバーがあるか
has_plain if {
	some server in input.servers
	not server.tls
}

# すべてのサーバーが TLS か（否定で書いたもの）
all_tls_by_not if {
	not has_plain
}

# すべてのサーバーが TLS か（count で書いたもの）
all_tls_by_count if {
	plain := [server | some server in input.servers; not server.tls]
	count(plain) == 0
}
