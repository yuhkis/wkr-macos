import XCTest
@testable import WKRCore

final class IOTrialTests: XCTestCase {
    func testEveryKanaRowMovesItsIAndUColumnsTogether() {
        let rows: [(PhysicalKey, String, String)] = [
            (.e, "きょ", "きゅ"), (.s, "しょ", "しゅ"), (.d, "ちょ", "ちゅ"),
            (.f, "にょ", "にゅ"), (.g, "ひょ", "ひゅ"), (.v, "みょ", "みゅ"),
            (.r, "りょ", "りゅ"), (.w, "うぉ", "ゑ"), (.a, "ぎょ", "ぎゅ"),
            (.z, "じょ", "じゅ"), (.c, "どぅ", "でゅ"), (.b, "びょ", "びゅ"),
            (.t, "ぴょ", "ぴゅ"), (.x, "とぅ", "てゅ"),
        ]
        for (root, iKana, uKana) in rows {
            XCTAssertEqual(WKRLayout.rules.first { $0.input == [root, .i] }?.kana, iKana, root.rawValue)
            XCTAssertEqual(WKRLayout.rules.first { $0.input == [root, .u] }?.kana, uKana, root.rawValue)
        }
    }

    func testSingleSmallAndContractedKanaInBothCommonModes() {
        let cases: [([PhysicalKey], String)] = [
            ([.m], "nn"), ([.y], "ltu"), ([.e, .m], "kann"), ([.e, .y], "kaltu"), ([.n], "ye"), ([.e, .n], "kye"),
            ([.i], "yo"), ([.u], "yu"), ([.e, .i], "kyo"), ([.e, .u], "kyu"),
            ([.q, .i], "lyo"), ([.q, .u], "lyu"), ([.i, .u], "yoyu"),
        ]
        for mode in [OutputMode.deferredRomaji, .prefixRomaji] {
            for (keys, expected) in cases {
                let engine = WKRTransducer(mode: mode)
                var actions = keys.flatMap { engine.process(.physical($0)).actions }
                actions += engine.process(.boundary(.enter)).actions
                let romaji = actions.compactMap { action -> String? in
                    if case .romaji(let text) = action { return text }
                    return nil
                }.joined()
                XCTAssertEqual(romaji, expected)
                XCTAssertFalse(engine.hasPendingInput)
            }
        }
    }

    func testOIsTheYaColumnAndThePublishedTableHasNoSymbolLayer() {
        for rules in [WKRLayout.rules, WKRLayout.rulesWithoutSymbolLayer] {
            XCTAssertEqual(rules.first { $0.input == [.p] }?.action, .romaji("-"))
            XCTAssertEqual(rules.first { $0.input == [.o] }?.kana, "や")
            XCTAssertEqual(rules.first { $0.input == [.s, .o] }?.kana, "しゃ")
            XCTAssertEqual(rules.first { $0.input == [.s, .n] }?.kana, "しぇ")
            XCTAssertFalse(rules.contains { $0.input.first == .o && $0.input.count > 1 })
            XCTAssertTrue(rules.allSatisfy { if case .romaji = $0.action { return true }; return false })
        }
    }
}
