package access

# 今日が土曜か日曜か
is_weekend if {
	time.weekday(time.now_ns()) in {"Saturday", "Sunday"}
}

# 表示用に大文字にした名前
display_name := upper(input.user.name)

# 文字列を角かっこで囲む
bracket(s) := $"[{s}]"
