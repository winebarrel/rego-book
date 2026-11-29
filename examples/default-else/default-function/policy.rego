package envs

# 環境名の表示用のラベル
default label(_) := "unknown"

label(env) := "production" if {
	env == "prod"
}

prod_label := label("prod")

dev_label := label("dev")
