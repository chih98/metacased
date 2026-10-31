import MetaCased

@MetaCased
enum Test {
    case one, two
    case three(Int)
    case four(value: String)
}

print(Test.Kind.three)
