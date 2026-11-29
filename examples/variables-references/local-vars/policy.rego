package greeting

# ユーザーの名前と役割を表示用の文字列にする
message := msg if {
	name := input.user.name
	role := input.user.role
	msg := $"{name} ({role})"
}
