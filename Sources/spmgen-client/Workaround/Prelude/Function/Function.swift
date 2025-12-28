public typealias EndoFunctionOf<T> = Function<T, T>

public typealias FunctionOf<F: FunctionSignatureProtocol> = Function<
  F.Input,
  F.Output
>

public protocol Function<Input, Output>: FunctionSignatureProtocol {
  typealias SyncSignature = SyncFunctionSignature<Input, Output>
  typealias AsyncSignature = AsyncFunctionSignature<Input, Output>

  init(_ call: @escaping SyncSignature)
  func callAsFunction(_ input: Input) async -> Output
}

// MARK: Calls

extension Function where Input == Void {
  @inlinable
  public func callAsFunction() async -> Output {
    return await callAsFunction(())
  }
}

extension Function where Input == Unit {
  @inlinable
  public func callAsFunction() async -> Output {
    return await callAsFunction(spmgen_client.unit)
  }
}

// MARK: Type erasure

extension Function {
  @inlinable
  public func eraseToFunction() -> some Function<Input, Output> { self }
}

// MARK: Static factory

extension Function where Input == Never {
  @inlinable
  public static var absurd: Self {
    return .init(spmgen_client.absurd)
  }
}

extension Function where Output == Void {
  @inlinable
  public static var void: Self {
    return .init { _ in }
  }
}

extension Function where Output == Unit {
  @inlinable
  public static var unit: Self {
    return .init { _ in spmgen_client.unit }
  }
}

extension Function {
  @inlinable
  public static func pure(
    _ output: Output
  ) -> Self {
    return .const(output)
  }

  @inlinable
  public static func const(
    _ value: Output
  ) -> Self {
    return .init(spmgen_client.const(value))
  }

  @inlinable
  public static func unimplemented(
    file: StaticString = #fileID,
    line: UInt = #line
  ) -> Self {
    return .init { _ in
      fatalError(
        "Call to unimplemented SyncFunction declared on \(file):\(line)."
      )
    }
  }
}
