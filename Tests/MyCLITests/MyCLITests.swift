//===----------------------------------------------------------------------===//
//
// This source file is part of the Swift open source project
//
// Copyright (c) 2026 Apple Inc. and the Swift project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See http://swift.org/LICENSE.txt for license information
// See http://swift.org/CONTRIBUTORS.txt for the list of Swift project authors
//
//===----------------------------------------------------------------------===//

import Testing
@testable import MyCLI

@Test func parsesArguments() throws {
    let command = try MyCLI.parse(["Hello", "--count", "3", "--uppercase"])
    #expect(command.message == "Hello")
    #expect(command.count == 3)
    #expect(command.uppercase)
}

@Test func rejectsInvalidCount() {
    #expect(throws: Error.self) {
        try MyCLI.parse(["Hello", "--count", "0"])
    }
}
