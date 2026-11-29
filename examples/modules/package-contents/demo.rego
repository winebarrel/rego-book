package demo

limit := 10

message := $"limit is {limit}"

with_local := x if {
	x := "local"
}

label(name) := $"server {name}"

web_label := label("web-1")

never if {
	false
}
