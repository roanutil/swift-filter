// AnyCollectionPredicate.swift
// Filter
//
//
// MIT License
//
// Copyright Andrew Roan

import Foundation

/// Builds predicates where the output is type-erased of the incoming `Root` and `Value` types.
public protocol AnyCollectionPredicate {
    associatedtype Output
    /// Builds a predicate of type `Output` for a given property on a root type.
    /// - Parameters
    ///  - filter: CollectionFilter<Value>
    ///  - keyPath: KeyPath<Root, Value>
    /// - Returns
    ///  - Output
    static func build<Value: Collection>(from filter: CollectionFilter<Value>, on keyPath: KeyPath<some Any, Value>)
        -> Output
}

extension AnyCollectionPredicate {
    /// Builds a predicate of type `Output` for a given `Value` type.
    /// - Parameters
    ///  - filter: CollectionFilter<Value>
    /// - Returns
    ///  - Output
    @inlinable
    public static func build(from filter: CollectionFilter<some Collection>) -> Output {
        build(from: filter, on: \.self)
    }
}
