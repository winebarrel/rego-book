package quota

# 契約の種類。pro、trial、free の順に判定する
plan := "pro" if {
	input.user.plan == "pro"
} else := "trial" if {
	input.user.trial
} else := "free"

# pro プランか
is_pro if {
	input.user.plan == "pro"
} else := false
