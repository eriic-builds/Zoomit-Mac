import AppKit

struct DrawingWidthScrollStepper {
    private static let pointsPerStep: CGFloat = 16
    private var remainder: CGFloat = 0

    mutating func reset() {
        remainder = 0
    }

    mutating func steps(
        deltaY: CGFloat,
        isPrecise: Bool,
        phase: NSEvent.Phase,
        momentumPhase: NSEvent.Phase
    ) -> Int {
        guard momentumPhase.isEmpty else {
            reset()
            return 0
        }
        guard isPrecise else {
            reset()
            return deltaY > 0 ? 1 : deltaY < 0 ? -1 : 0
        }
        if !phase.intersection([.ended, .cancelled]).isEmpty {
            reset()
            return 0
        }
        if phase.contains(.began) {
            reset()
        }
        guard deltaY != 0 else { return 0 }

        if remainder != 0 && (deltaY > 0) != (remainder > 0) {
            reset()
        }
        let total = remainder + deltaY
        remainder = total.truncatingRemainder(dividingBy: Self.pointsPerStep)
        return Int(total / Self.pointsPerStep)
    }
}
