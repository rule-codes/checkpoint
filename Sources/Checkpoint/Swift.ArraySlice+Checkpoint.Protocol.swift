extension Swift.ArraySlice: Checkpoint.`Protocol` {
    @inlinable
    public var checkpoint: Checkpoint { Checkpoint(self) }

    @inlinable
    public mutating func seek(to checkpoint: Checkpoint) { self = checkpoint.input }
}
