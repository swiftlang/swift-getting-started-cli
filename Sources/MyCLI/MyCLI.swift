//===----------------------------------------------------------------------===//
//
// This source file is part of the Swift open source project
//
// Copyright (c) 2023-2026 Apple Inc. and the Swift project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See http://swift.org/LICENSE.txt for license information
// See http://swift.org/CONTRIBUTORS.txt for the list of Swift project authors
//
//===----------------------------------------------------------------------===//

import ArgumentParser
import Figlet

@main
struct MyCLI: ParsableCommand {
    static let configuration = CommandConfiguration(
        commandName: "mycli",
        abstract: "Print a message as ASCII art."
    )

    @Argument(help: "The message to print.")
    var message: String

    @Option(name: .shortAndLong, help: "The number of times to print the message.")
    var count = 1

    @Flag(help: "Convert the message to uppercase.")
    var uppercase = false

    func validate() throws {
        guard count >= 1 else {
            throw ValidationError("Please specify a count of at least 1.")
        }
    }

    func run() {
        let text = uppercase ? message.uppercased() : message
        for _ in 0..<count {
            Figlet.say(text)
        }
    }
}
