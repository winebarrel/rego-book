package docs

import future.keywords.and
import future.keywords.or

# 管理者か所有者なら編集できる
can_edit if {
	input.user.admin or input.user.owner
}

# 管理者か、レビュー済みの文書の所有者なら公開できる
can_publish if {
	input.user.admin or input.user.owner and input.doc.reviewed
}

# 管理者か所有者で、文書がレビュー済みなら公開できる
can_publish_grouped if {
	(input.user.admin or input.user.owner) and input.doc.reviewed
}
