#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Frequency
    import Testing

    extension Allocations {
        @Test
        func `Frequency.hertz(_:) of a Double`() {
            Self.record("Frequency.hertz(_:)", expected: 0) {
                Benchmark.consume(Frequency.hertz(440.0))
            }
        }

        @Test
        func `Tagged.angular of a frequency`() {
            let frequency = Frequency.hertz(440.0)
            Self.record("Tagged::Tagged.angular", expected: 0) {
                Benchmark.consume(frequency.angular)
            }
        }

        @Test
        func `Tagged.period of a frequency`() {
            let frequency = Frequency.hertz(440.0)
            Self.record("Tagged::Tagged.period", expected: 0) {
                Benchmark.consume(frequency.period)
            }
        }

        @Test
        func `Tagged.frequency of an angular frequency`() {
            let angular = Frequency.Angular.amount(6.0)
            Self.record("Tagged::Tagged.frequency", expected: 0) {
                Benchmark.consume(angular.frequency)
            }
        }

        @Test
        func `Tagged.frequency of a duration`() {
            let duration = Time.Duration.seconds(0.5)
            Self.record("Tagged::Tagged.frequency", expected: 0) {
                Benchmark.consume(duration.frequency)
            }
        }
    }
#endif
