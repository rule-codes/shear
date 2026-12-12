#if (os(macOS) || os(Linux)) && !DEBUG
    import Axis
    import Benchmark
    import Foundation
    import Scale
    import Shear
    import Testing

    extension Allocations {
        static let shear = try! Shear<2, Double>(target: .primary, source: .secondary, factor: Scale(0.5))
        static let encodedShear = Data(#"{"target":0,"source":1,"factor":0.5}"#.utf8)

        @Test
        func `Shear init by hand`() {
            Self.record("Shear.init(target:source:factor:)", expected: 0) {
                Benchmark.consume(try? Shear<2, Double>(target: .primary, source: .secondary, factor: Scale(0.5)))
            }
        }

        @Test
        func `Shear inverse by hand`() {
            Self.record("Shear.inverse", expected: 0) { Benchmark.consume(Self.shear.inverse) }
        }

        @Test
        func `Shear encode by hand`() {
            let encoder = JSONEncoder()
            Self.record("Shear.encode(to:)", expected: 11) { Benchmark.consume(try? encoder.encode(Self.shear)) }
        }

        @Test
        func `Shear decode by hand`() {
            let decoder = JSONDecoder()
            Self.record("Shear.init(from:)", expected: 13) {
                Benchmark.consume(try? decoder.decode(Shear<2, Double>.self, from: Self.encodedShear))
            }
        }
    }
#endif
