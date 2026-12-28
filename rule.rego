package lab

deny contains "Build is not from the main branch" if {
    input.branch != "main"
}
