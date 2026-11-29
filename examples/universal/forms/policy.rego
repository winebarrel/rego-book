package servers

# すべてのサーバー名が 8 文字以下か
all_short_names if {
	every server in input.servers {
		count(server.name) <= 8
	}
}

# すべてのラベルのキーと値が空でないか
all_labels_filled if {
	every key, value in input.labels {
		key != ""
		value != ""
	}
}
