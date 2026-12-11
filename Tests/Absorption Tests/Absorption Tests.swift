import Absorption
import Quantity_Test_Support
import Testing

enum `Absorption Tests` {}

extension `Absorption Tests` {
    @Suite struct `Absorption is a kind of quantity in one (a pure number)` {
        @Test func `Its dimension is one`() {
            #expect(Absorption.dimension == Quantity.Dimension())
            #expect(Quantity.Laws.dimension(Absorption.self))
        }

        @Test func `An amount given in one (a pure number) keeps its scalar`() {
            #expect(Absorption.amount(2.5).underlying == 2.5)
        }

        @Test func `An amount is laid out exactly as its scalar`() {
            #expect(MemoryLayout<Absorption.Value<Double>>.size == MemoryLayout<Double>.size)
            #expect(MemoryLayout<Absorption.Value<Double>>.stride == MemoryLayout<Double>.stride)
            #expect(MemoryLayout<Absorption.Value<Double>>.alignment == MemoryLayout<Double>.alignment)
        }
    }

    @Suite struct `Amounts of absorption add, scale and compare as every kind does` {
        @Test(arguments: [(-3.0, 2.5), (0, 0), (1.5, 1.5), (12, -0.25)])
        func `They add as their scalars add`(lhs: Double, rhs: Double) {
            #expect(Quantity.Laws.addition(Absorption.self, lhs, rhs))
        }

        @Test(arguments: [(-3.0, 2.0), (0, 7), (1.5, -4), (12, 0.5)])
        func `They scale as their scalars scale`(amount: Double, factor: Double) {
            #expect(Quantity.Laws.scaling(Absorption.self, amount, by: factor))
            #expect(Quantity.Laws.division(Absorption.self, amount, by: factor))
        }

        @Test(arguments: [(-3.0, 2.0), (2, 2), (5, -1)])
        func `They compare as their scalars compare`(lhs: Double, rhs: Double) {
            #expect(Quantity.Laws.comparison(Absorption.self, lhs, rhs))
        }

        @Test func `They never mix with another kind of the same dimension`() {
            enum Ratio: Quantity.Kind {
                static var dimension: Quantity.Dimension { Quantity.Dimension() }
            }
            #expect(Ratio.dimension == Absorption.dimension)
            #expect(Absorption.Value<Double>.self != Tagged<Ratio, Double>.self)
        }
    }
}
