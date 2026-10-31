/// A macro that takes an enum and
/// * Creates a nested enum named `Kind` that includes the cases with associated types removed
/// * Creates a value named `kind` that maps the root case to its Kind case
///
/// Why?
///  Because enums with associated value are a great way to structure state machines, but sometimes we want to pass what is essentially an enum-case-type value without its associated value. This nested Kind macro makes that possible without needing to make every associated vlaue optional.

@attached(member, names: named(Kind), named(kind))
public macro MetaCased() = #externalMacro(module: "MetaCasedMacros", type: "MetaCasedMacro")
