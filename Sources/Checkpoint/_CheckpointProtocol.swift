public protocol _CheckpointProtocol: ~Copyable, ~Escapable {

    associatedtype Checkpoint

    var checkpoint: Checkpoint { get }

    mutating func seek(to checkpoint: Checkpoint)
}
