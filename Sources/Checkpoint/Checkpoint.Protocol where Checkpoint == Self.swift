extension Checkpoint.`Protocol` where Self: Copyable, Checkpoint == Self {

    @inlinable
    public var checkpoint: Self {
        self
    }

    @inlinable
    public mutating func seek(to checkpoint: Self) {
        self = checkpoint
    }
}
