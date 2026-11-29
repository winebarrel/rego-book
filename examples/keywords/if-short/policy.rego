package servers

# 管理者か
is_admin if input.user.role == "admin"

# サーバーの名前
names contains server.name if some server in input.servers
