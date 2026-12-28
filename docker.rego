package docker

users := [trim_space(substring(line, 5, -1)) |
    some line in split(input.dockerfile, "\n")
    startswith(line, "USER ")
]

deny contains "No USER line, so the box runs as root" if {
    count(users) == 0
}

deny contains "The box must not run as root" if {
    users[count(users) - 1] in {"root", "0"}
}
