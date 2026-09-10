import MetaCased

@MetaCased
enum Test {
    case one, two
    case three(Int)
}

print(Test.Kind.three)
