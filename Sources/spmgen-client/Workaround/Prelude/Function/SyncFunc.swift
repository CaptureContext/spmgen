import Foundation

public typealias SyncFuncEndoOf<T> = SyncFunc<T, T>

public typealias SyncFuncOf<F: FunctionSignatureProtocol> = SyncFunc<
  F.Input,
  F.Output
>

public struct SyncFunc<Input, Output>: SyncFunction {
  public var call: SyncSignature

  public init(_ call: @escaping (Input) -> Output) {
    self.call = call
  }

  public func callAsFunction(_ input: Input) -> Output {
    self.call(input)
  }
}

// MARK: Type erasure

extension SyncFunction {
  @inlinable
  public func eraseToSyncFunc() -> SyncFunc<Input, Output> {
    return .init(callAsFunction)
  }
}
