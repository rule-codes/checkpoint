public enum Checkpoint {}

extension Checkpoint {

    public typealias `Protocol` = _CheckpointProtocol
}

@available(*, deprecated, message: "rewrite: Checkpoint.`Protocol`")
public typealias Restorable = Checkpoint.`Protocol`
