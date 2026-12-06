extension Swift.Substring.UTF8View: Checkpoint.`Protocol` {
    public var checkpoint: Checkpoint { Checkpoint(self) }
    public mutating func seek(to checkpoint: Checkpoint) { self = checkpoint.input }
}
