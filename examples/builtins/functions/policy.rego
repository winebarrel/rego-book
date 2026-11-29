package containers

# すべてのイメージが社内のレジストリのものか
images_from_registry if {
	every c in input.containers {
		regex.match(`^registry\.example\.com/`, c.image)
	}
}

# コンテナのメモリの合計（バイト）
total_memory_bytes := sum([units.parse_bytes(c.memory) | some c in input.containers])

# コンテナのメモリの合計（GiB）
total_memory_gib := total_memory_bytes / units.parse_bytes("1Gi")

# イメージの取得方針。指定がなければ IfNotPresent
pull_policy(c) := object.get(c, "imagePullPolicy", "IfNotPresent")

# コンテナごとのイメージの取得方針
pull_policies := {c.name: pull_policy(c) | some c in input.containers}

# コンテナの数とメモリの合計
summary := sprintf("%d containers, %v GiB", [count(input.containers), total_memory_gib])
