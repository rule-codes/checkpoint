extension Swift.Substring.UTF8View: Checkpoint.`Protocol` {
    @_implements(_CheckpointProtocol,Checkpoint)
    public typealias _CheckpointSnapshot = Checkpoint::Checkpoint.Snapshot<Self>

    @_disfavoredOverload
    @inlinable
    public var checkpoint: _CheckpointSnapshot { .init(self) }

    @inlinable
    public mutating func seek(to checkpoint: _CheckpointSnapshot) { self = checkpoint.input }
}
