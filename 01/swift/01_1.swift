import Foundation

func read(from path: String) throws -> [String] {
    let content = try String(contentsOfFile: path, encoding: String.Encoding.utf8)
    let lines = content.split(separator: "\n").map({ String($0) })
    return lines
}

func main(input path: String) throws {
    let commands = try read(from: path)

    var i = 50
    var clicks = 0
    for command in commands {
        let dir = command.first!
        let distance = Int(command.dropFirst())!
        let di = dir == "L" ? -distance : distance
        i += di
        let i0 = i
        if i < 0 {
            i = 100 - abs(i) % 100
        }
        if i > 99 {
            i = i % 100
        }
        if i == 0 {
            clicks += 1
        }
        print(dir, distance, di, i0, i, clicks)
    }
}

let inputPath = CommandLine.arguments.dropFirst().first ?? "input.txt"
try main(input: inputPath)
