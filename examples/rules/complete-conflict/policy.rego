package quota

# 契約プランごとの、作成できるプロジェクトの上限
max_projects := 100 if {
	input.user.plan == "pro"
}

max_projects := 3 if {
	input.user.trial
}
