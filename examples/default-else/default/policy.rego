package quota

# 管理者なら許可し、それ以外は false
default allow := false

allow if {
	input.user.role == "admin"
}

# 作成できるプロジェクトの上限。pro プランなら 100、それ以外は 3
default max_projects := 3

max_projects := 100 if {
	input.user.plan == "pro"
}
