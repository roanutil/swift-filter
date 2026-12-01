// OptionalAnySequencePredicate.swift
// Filter
//
//
// MIT License
//
// Copyright Andrew Roan

import Foundation

/// Builds predicates where the output is type-erased of the incoming `Root` and `Value?` types.
public protocol OptionalAnySequencePredicate: AnySequencePredicate {
    /// Builds a predicate of type `Output` for a given property on a root type.
    /// - Parameters
    ///  - filter: SequenceFilter<Value>.Optional
    ///  - keyPath: KeyPath<Root, Value?>
    /// - Returns
    ///  - Output
    static func build<Value: Sequence>(
        from filter: SequenceFilter<Value>.Optional,
        on keyPath: KeyPath<some Any, Value?>
    )
        -> Output
}

extension OptionalAnySequencePredicate {
    /// Builds a predicate of type `Output` for a given `Value` type.
    /// - Parameters
    ///  - filter: SequenceFilter<Value>.Optional
    /// - Returns
    ///  - Output
    @inlinable
    public static func build(from filter: SequenceFilter<some Sequence>.Optional) -> Output {
        build(from: filter, on: \.self)
    }
}
