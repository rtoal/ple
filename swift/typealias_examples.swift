// A typealias gives a new name to an existing type. It does NOT create a
// new type: the alias and the original are completely interchangeable.

typealias Celsius = Double
typealias Fahrenheit = Double

func toFahrenheit(_ c: Celsius) -> Fahrenheit {
    return c * 9 / 5 + 32
}

let boiling: Celsius = 100
assert(toFahrenheit(boiling) == 212)

// Because aliases are not new types, nothing stops you from mixing them up.
// Here a Fahrenheit value is happily accepted where a Celsius is expected.
let bodyTemperature: Fahrenheit = 98.6
let oops = toFahrenheit(bodyTemperature)
assert(oops > 200)

// Aliases are great for naming long or complicated function types
typealias Predicate<T> = (T) -> Bool
typealias BinaryOperation = (Int, Int) -> Int

func count<T>(_ items: [T], where test: Predicate<T>) -> Int {
    return items.filter(test).count
}

let isEven: Predicate<Int> = { $0 % 2 == 0 }
assert(count([1, 2, 3, 4, 5, 6], where: isEven) == 3)

let operations: [String: BinaryOperation] = ["+": (+), "*": (*), "max": max]
assert(operations["+"]!(3, 4) == 7)
assert(operations["*"]!(3, 4) == 12)
assert(operations["max"]!(3, 4) == 4)

// Generic aliases can fix some of the type parameters
typealias StringDictionary<Value> = Dictionary<String, Value>
typealias Pair<T> = (first: T, second: T)

var ages: StringDictionary<Int> = ["Alice": 30, "Bob": 25]
ages["Chi"] = 41
assert(ages.count == 3)

let corners: Pair<Int> = (first: 0, second: 10)
assert(corners.second - corners.first == 10)

// Aliases can name a protocol composition
protocol Named { var name: String { get } }
protocol Aged { var age: Int { get } }
typealias Person = Named & Aged

struct Student: Person {
    let name: String
    let age: Int
}

func describe(_ p: Person) -> String {
    return "\(p.name) is \(p.age)"
}
assert(describe(Student(name: "Dana", age: 19)) == "Dana is 19")

// The standard library uses aliases too: Void is just ()
let nothing: Void = ()
assert(type(of: nothing) == Void.self)

print("All typealias examples passed")
