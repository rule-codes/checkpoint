extension Swift.Substring.UTF8View: Checkpoint.`Protocol` {
    @_implements(_CheckpointProtocol,Checkpoint)
    public typealias _CheckpointWitness = _CheckpointSnapshot

    @_disfavoredOverload
    @inlinable
    public var checkpoint: _CheckpointSnapshot { .init(self) }

    @inlinable
    public mutating func seek(to checkpoint: _CheckpointSnapshot) { self = checkpoint.input }
}
