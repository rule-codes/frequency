import Frequency
import Testing

enum `Frequency Tests` {}

extension `Frequency Tests` {
    @Suite struct `Frequency is a kind of quantity in hertz` {
        @Test func `Its dimension is time: -1`() {
            #expect(Frequency.dimension == Quantity.Dimension(time: -1))
        }

        @Test func `An amount given in hertz keeps its scalar`() {
            #expect(Frequency.hertz(2.5).underlying == 2.5)
        }
    }

    @Suite struct `A frequency is one over a duration` {
        @Test func `One over a duration, and back`() {
            let frequency = Time.Duration.seconds(0.5).frequency
            #expect(frequency == Frequency.hertz(2.0))
            #expect(frequency.period == Time.Duration.seconds(0.5))
        }

        @Test func `An angular frequency is two pi times a frequency, both ways`() {
            let angular = Frequency.hertz(2.0).angular
            #expect(angular == Frequency.Angular.amount(4 * Double.pi))
            #expect(angular.frequency == Frequency.hertz(2.0))
            #expect(Frequency.Angular.dimension == Frequency.dimension)
        }

        @Test(arguments: [0, 1, 440, -0.1, .leastNonzeroMagnitude, .greatestFiniteMagnitude.nextDown, .greatestFiniteMagnitude])
        func `A turn is two pi at every size of the value`(_ value: Double) {
            #expect(Frequency.hertz(value).angular.underlying == value * 2 * Double.pi)
            #expect(Frequency.Angular.amount(value).frequency.underlying == value / (2 * Double.pi))
        }

        @Test func `A turn is two pi for values spread over every finite size`() {
            for step in 0..<1000 as Range<UInt64> {
                let value = Double(bitPattern: step &* 0x9E37_79B9_7F4A_7C15 % Double.infinity.bitPattern)
                #expect(Frequency.hertz(value).angular.underlying == value * 2 * Double.pi)
                #expect(Frequency.Angular.amount(value).frequency.underlying == value / (2 * Double.pi))
            }
        }
    }
}
