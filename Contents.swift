import UIKit

// 1.შექმენით ორი ინტეჯერის ცვლადი, შემთხვევითი რიცხვის გენერაციით. შეკრიბეთ და ჯამი დაბეჭდეთ თუ ის ლუწია ან მეტია 100-ზე.

let int1 = Int.random(in: 1...100)
let int2 = Int.random(in: 1...100)


let sum = int1 + int2

if sum % 2 == 0 || sum>100 {
    print("\(sum)")
}

// 2.შექმენით ცვლადი სახელად grade რომელიც იქნება შემთხვევითად შერჩეული რიცხვი 1-დან 100-მდე. switch statement-ის გამოყენებით დაწერეთ პროგრამა რომელიც კონსოლში გამოგვიტანს თუ რა შეფასებას მიიღებს სტუდენტი იმ შემთხვევაში თუ დაგენერირებულ ქულას მიიღებს გამოცდაზე. >90 => A; 80+ => B; >70 => C; >60 => D; >40 => E; <40 => F;

let grade = Int.random(in: 1...100)

switch grade {
case 91...100: print("A")
case 81...90: print("B")
case 71...80: print("C")
case 61...70: print("D")
case 41...60: print("E")
case 0...40: print("F")
default: print("nill")
}

// 3.ციკლის გამოყენებით დინამიურად დააგენერირეთ შემთხვევითი რიცხვების 10 მონაცემიანი ოფშენალ მასივი. იმ შემთხვევაში თუ დაგენერირებული მონაცემი იქნება ხუთის ჯერადი მასივს დავამატოთ nil სხვა შემთხვევაში დავამატოთ დაგენერირებული რიცხვი.

var array: [Int?] = []

for _ in 1...10 {
    let randomNumbers = Int.random(in: 1...10000)
    if randomNumbers % 5 == 0 {
        array.append(nil)
    } else {
        array.append(randomNumbers)
    }
}

let newArray = array.map  { $0 != nil ? "\($0!)" : "nil" }
print(newArray.joined(separator: " "))


//4.მესამე ამოცანაში დაგენერირებული მასივისგან შექმენით ახალი მასივი რომელშიც აღარ გვექნება optional მონაცემები. გამოიყენეთ optional unwrapping-ი.

var secondArray: [Int] = []

for item in array {
    if let number = item {
        secondArray.append(number)
    }
}
print(secondArray)

// 5.მოცემული გვაქვს integer-ების მასივი [1, 7, 12, 15, 7, 13, 5, 7, 9, 12, 23, 7]. მოცემული მასივისგან შექმენით ახალი მასივი(Array) სადაც ყველა მონაცემი იქნება უნიკალური. ამოცანა გააკეთეთ Set-ის გარეშე.

let integer = [1, 7, 12, 15, 7, 13, 5, 7, 9, 12, 23, 7]

var uniqueNumbers: [Int] = []

for number in integer {
    if !uniqueNumbers.contains(number) {
        uniqueNumbers.append(number)
    }
}
print(uniqueNumbers)

// 6.მოცემული გვაქვს ორი მასივი let names = [“გელა“, “ზაირა“, “შალვა“, “მურადი“, “მაყვალა“] და let grades = [80, 23, 71, 75, 100]. მოცემული მასივებისგან დინამიურად შექმენით Dictionary სადაც names პირველი ელემენტი იქნება dictionary-ის key ხოლო grades-ის ბოლო ელემენტი value. შესაბამისად names-ის მეორე ელემენტს უნდა შეესაბამებოდეს grades-ის ბოლოს წინა ელემენტი და ა.შ. დაბეჭდეთ სახელი რომელსაც ყველაზე მაღალი შეფასება აქვს.


var names = ["გელა", "ზაირა", "შალვა", "მურადი", "მაყვალა"]
var grades = [80, 23, 71, 75, 100]
             
let Grades = Array(grades.reversed())

var result: [String:Int] = [:]

for (index, name) in names.enumerated() {
    result[name] = Grades[index]
}

print(result)

if let hightScore = result.max(by: { $0.value < $1.value }) {
    print(hightScore.key)
}


//7 .ციკლის გამოყენებით დინამიურად დააგენერირეთ 1-დან 10-მდე ინტერვალში შემთხვევითი რიცხვების 100 მონაცემიანი მასივი. დაბეჭდეთ ყველაზე ხშირად გამეორებადი რიცხვი.

var numbers: [Int] = []

for _ in 1...100 {
    let randomNumber = Int.random(in: 1...10)
    numbers.append(randomNumber)
}

var sameNumebrs: [Int:Int] = [:]

for number in numbers {
    sameNumebrs[number, default : 0] += 1
}

if let mostUsedNumbers = sameNumebrs.max(by: { $0.value < $1.value }) {
    print(mostUsedNumbers.key)
}

// 8.დააგენერირეთ 2 შემთხვევითი რიცხვი 1-დან 100-მდე და დაბეჭდეთ ის რიცხვი რომლის გამყოფების ჯამიც მეტია.

let number1 = Int.random(in: 1...100)
let number2 = Int.random(in: 1...100)

func divisors(_ n: Int) -> Int {
    var sum = 0
    for i in 1...n {
        if n % i == 0 {
            sum += i
        }
    }
    return sum
}

let forNumber1 = divisors(number1)
let forNumber2 = divisors(number2)

if forNumber1 > forNumber2 {
    print(number1)
} else if number2 > number1 {
    print(number2)
} else {
    print("equal")
}
