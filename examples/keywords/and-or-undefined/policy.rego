package docs

import future.keywords.and
import future.keywords.or

# 管理者か所有者なら編集できる
can_edit if {
	input.user.admin or input.user.owner
}

# 管理者か、社内のメールアドレスのユーザーなら閲覧できる
can_view if {
	input.user.admin or endswith(input.user.email, "@example.com")
}

# 管理者で、かつ所有者なら削除できる
can_delete if {
	input.user.admin and input.user.owner
}
