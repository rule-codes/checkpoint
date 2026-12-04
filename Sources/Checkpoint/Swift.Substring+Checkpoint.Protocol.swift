extension Swift.Substring: Checkpoint.`Protocol` {
    public var checkpoint: Checkpoint { Checkpoint(self) }
    public mutating func seek(to checkpoint: Checkpoint) { self = checkpoint.input }
}
