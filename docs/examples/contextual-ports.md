# Contextual parts and conjugated ports

The [complete original model](../../data/examples/contextual-ports.sysml) describes two contextual usages of one reusable `Device` definition, an optional referential spare, and a controller connected to the devices through original and conjugated ports. It also separates subsetting from redefinition.

**Status: handwritten native SysML v2; source-reviewed only.** This is neither converted output nor a runtime instantiation. No SysML parser, model engine, OCL evaluator or execution was run. The observations below are expectations derived from selected source clauses, not an observed parsed model or a conformance result.

Start with [parts and ports](../parts-and-ports.md). The detailed concept pages cover [PartDefinition](../concepts/part-definition.md), [PartUsage](../concepts/part-usage.md), [PortDefinition](../concepts/port-definition.md), [PortUsage](../concepts/port-usage.md) and [ConnectionUsage](../concepts/connection-usage.md); their property tables describe metamodel declarations. The [property rules](../research/property-rules.md) distinguish those bounds and serialization defaults from multiplicities in this example. The [v1-to-v2 migration crosswalk](../research/v1-v2-migration-crosswalk.md) provides the companion migration research; this native-v2 example supplies no evidence of a successful conversion.

## Read the context before the port

`primary` and `secondary` are different PartUsage declarations, both typed by `Device`. They inherit access to the single declaration `Device::control`. The chains `primary.control` and `secondary.control` retain different paths to that terminal feature; collapsing them to `Device::control` would discard context. A dot navigates features, while `::` identifies members through namespaces. [D, N]

Both contextual usages explicitly subset `Installation::devices`. Subsetting constrains their values to come from `devices` and adds features; it does not replace that collection. `TwoDeviceInstallation` instead redefines the inherited `devices`, tightening `[2..*]` to `[2]`. The unnamed redefining declaration has effective name `devices` and retains the original declaration as its redefinition target. It is not an unrelated same-name feature. [D, U, N]

The model does **not** assert that `primary` and `secondary` select different device values, nor that together they cover `devices`. Subsets need not be disjoint or exhaustive. The composition rule permits sharing between composite usages on the same featuring instance. Thus an exactly-two-device installation can still have both roles select the same device, leaving the other device outside these named roles. This is a deliberate limit of the small example. [D, U]

`spare` remains an owned PartUsage declaration in `Installation`. Its `ref` flag makes its values referential, while `[0..1]` independently permits absence and allows at most one value. Neither ownership nor its spelling establishes that it is different from, or the same as, a member of `devices`; no such relationship is declared. [U]

## Declaration-by-declaration expectations

These are expected source-level and effective observations for later inspection, not assertions that a tool has produced the corresponding abstract syntax. Bounds below constrain values for each featuring instance, if such instances exist.

| Declaration | Expected observation | Evidence |
|---|---|---|
| `package ContextualPortsExample` | Scopes the declarations. It does not create an installation instance. | D |
| `item def Command` | Declares the kind used by the `command` feature. No item value or behavior is created. | D, G3 |
| `item def Report` | Declares the kind used by `report`. | D, G3 |
| `item def Session` | Declares the kind used by `session`. | D, G3 |
| `port def ControlPort` | Defines an interaction point and implicitly has the nested conjugated definition `ControlPort::'~ControlPort'`. | P, G3 |
| `in item command : Command` | An input ItemUsage, referential because it is directed; implicit multiplicity `[1..1]` under the usage-default conditions. | U, P |
| `out item report : Report` | An output ItemUsage, referential; implicit `[1..1]`. | U, P |
| `inout item session : Session` | A bidirectional ItemUsage, referential; implicit `[1..1]`. | U, P |
| `part def Device` | The reusable PartDefinition; it owns the `control` declaration. | D, T |
| `port control : ControlPort` | PortUsage typed by the original definition; implicit `[1..1]`. It is referential in this part-owned context. | U, P, R |
| `part def Controller` | PartDefinition owning the two controller-side port usages. | D, T |
| `port primaryControl : ~ControlPort` | PortUsage typed by the conjugated definition, with implicit `[1..1]`; referential in this context. | U, P, R |
| `port secondaryControl : ~ControlPort` | A distinct PortUsage with the same conjugated typing and implicit `[1..1]`. | U, P, R |
| `part def Installation` | Owns the collection, roles, spare, controller and connections. No installation occurrence is instantiated. | D, T |
| `part devices : Device[2..*]` | Composite PartUsage with explicit lower bound 2 and unbounded upper bound. | U, T |
| `part primary : Device[1] subsets devices` | Composite PartUsage; explicit `[1..1]`, explicit typing and explicit subsetting of `devices`. | D, U |
| `part secondary : Device[1] subsets devices` | Another composite contextual usage with the same bounds/type and its own subsetting relationship. | D, U |
| `ref part spare : Device[0..1]` | Referential PartUsage with explicit optional bounds; it is not a ReferenceUsage and does not subset `devices`. | U |
| `part controller : Controller` | Composite PartUsage with implicit `[1..1]`; the chains navigate through this usage to its inherited controller ports. | D, U |
| `connection primaryLink[1] ...` | Binary ConnectionUsage, explicitly `[1..1]`, whose related-feature paths are `controller.primaryControl` then `primary.control`. Its end references do not declare a transfer. | N, C, G4 |
| `connection secondaryLink[1] ...` | A distinct binary ConnectionUsage with explicit `[1..1]` and paths `controller.secondaryControl` then `secondary.control`. | N, C, G4 |
| `part def TwoDeviceInstallation :> Installation` | Specializes `Installation`, inheriting its features subject to redefinition. | D, U, G2 |
| `part redefines devices[2]` | Replaces inherited `devices` in the specialized context with effective name `devices`, explicit `[2..2]`, and the `Device` typing constraint inherited through redefinition. It does not alter the base declaration's `[2..*]`. | D, U, N |

The explicit `[1]` on each connection is intentional. Ordinary ConnectionUsages are excluded from the special implicit `[1..1]` usage default. Their end features have their own `[1..1]` rule; an end's multiplicity is distinct from the number of connections. The `[1]` on each subset role is also explicit, so the example does not depend on the tighter default that requires no explicit owned subsetting/redefinition. [U, C]

## Expected conjugated directions

`~ControlPort` is shorthand for typing by `ControlPort::'~ControlPort'`. The controller-side usage conforms to the corresponding original usage: inherited `in` and `out` directions reverse, and `inout` remains unchanged. Types remain `Command`, `Report` and `Session`. Directions are relative to the relevant port context. [P]

| Feature | At `primary.control` and `secondary.control` (`ControlPort`) | At `controller.primaryControl` and `controller.secondaryControl` (`~ControlPort`) |
|---|---|---|
| `command : Command` | `in` | `out` |
| `report : Report` | `out` | `in` |
| `session : Session` | `inout` | `inout` |

The `connect ... to ...` ordering identifies the binary connection's source and target related features. It is not a universal payload-flow arrow: the port feature directions already differ within each port. There are no flow usages, transfer actions, bindings or behavioral executions in this example. The connection and matching features permit describing interactions; the model does not specify or demonstrate any transfer execution. [P0, C]

## Expectations for a future migration fixture

There is no paired v1 input, converter invocation, converted output or trace artifact here. The following are proposed semantic invariants for a future, separately pinned v1-to-v2 fixture, subject to the crosswalk's source review. They are not current conversion test results.

1. Preserve one reusable `Device` definition and the distinct `primary` and `secondary` usages with their typing and ownership contexts. Do not duplicate the definition or merge the usages because their types match.
2. Preserve composition independently of ownership: the device roles and controller are composite; `spare` is referential and optional; the part-owned ports and directed item features are referential.
3. Preserve effective bounds and their provenance: base `devices[2..*]`, specialized `devices[2]`, both roles `[1]`, spare `[0..1]` and links `[1]`; record the implicit `[1..1]` conditions for the controller, ports and directed items. Do not copy a metamodel property's bounds onto these modeled values.
4. Preserve the two subsetting relationships separately from the redefinition. Retain the redefinition target, effective name and effective typing. Equivalent explicit spelling may be acceptable; comparisons must distinguish declared names/typing from effective constraints. Do not add disjointness or coverage of `devices`.
5. Preserve each complete, ordered endpoint path and its owning connection. The two paths ending in `Device::control` must remain distinguishable by their first step. Endpoint order is structural evidence, not evidence of payload execution.
6. Preserve original versus conjugated port typing and the full direction table, including unchanged `inout`. Equivalent notation using `ControlPort::'~ControlPort'` may represent the same typing; literal retention of the tilde shorthand is not itself the invariant.
7. Do not infer new transfer behavior, a runtime instance, or successful execution from structurally preserved connections.

## Negative controls to retain with that fixture

Apply one mutation at a time to a future copy. None of these controls has been executed. A control can remain valid SysML while correctly failing semantic equivalence with the reference; parser rejection is not the expected outcome for every mutation.

| Mutation | Expected mismatch to detect |
|---|---|
| Remove `ref` from `spare`, keeping `[0..1]`. | Changes referential values to composite values while preserving optionality and declaration ownership. |
| Change spare bounds from `[0..1]` to `[1]`. | Loses optionality while retaining referentiality. |
| Change the redefining `devices[2]` to `devices[3]`. | Changes the specialized cardinality, even though 3 is within the base `[2..*]`. |
| Remove `subsets devices` from `primary`, retaining its type and `[1]`. | Loses the membership constraint on role values; the same name, type and bounds do not restore it. |
| In `primaryLink`, replace `primary.control` with `secondary.control`. | Changes the contextual endpoint while preserving the terminal port declaration and its type. |
| Change only `primaryControl : ~ControlPort` to `primaryControl : ControlPort`. | Loses conjugated typing: its `command` becomes `in`, `report` becomes `out`, and `session` stays `inout`. The original/conjugate matching guarantee is lost; this alone does not prove that a generic connection must be rejected. |

## Source-review record

Reviewed against the already available OMG **SysML 2.0 Language, Part 1**, `formal/2026-03-02` (March 2026). The local `sandbox/official-sources/SysML-Language.pdf` was 3,804,140 bytes, with SHA-256 `46e6c0476a6f1f34f367d57e039d56659bff75e41d2e4b3d37ca4cadea84a83a`, matching the [source manifest](../../data/source-manifest.json). Inspection used its existing extracted text. Page pairs below are **printed page / physical one-based PDF page**, not text-file line numbers.

| Key | Exact source location inspected | Basis for the review |
|---|---|---|
| D | [§7.6.1, printed 31–33 / PDF 63–65][D] | Definitions/usages, inherited features, contextual reuse, subsetting and replacement by redefinition. |
| U | [§7.6.2–4, printed 40–42 / PDF 72–74][U] | Definition specialization; usage typing/subsetting/redefinition; multiplicity, directions, composition and `ref`; the `Person`/`ChildlessPerson` examples. |
| N | [§7.6.5–6, printed 42–43 / PDF 74–75][N] | Effective names and the `Engine`/`FourCylinderEngine` multiplicity-redefinition pattern; feature chains retain paths. |
| T | [§7.11.2, printed 60–61 / PDF 92–93][T] | Part declaration/typing rules and optional `ref part driver` example. |
| P0 | [§7.12.1, printed 61 / PDF 93][P0] | Port-feature matching, conjugate directions and flows as a separate modeling construct. |
| P | [§7.12.2–3, printed 63 / PDF 95][P] | Port typing, referential feature restriction, `~P` equivalence and reversal of directed features. |
| C | [§7.13.2, printed 68 / PDF 100][C] and [printed 71 / PDF 103][C2] | End reference subsetting and end cardinality; named binary `connection ... connect ... to ...` shorthand. |
| G1 | [§8.2.2.6.2, printed 169–170 / PDF 201–202][G1] | Directed/referential prefixes, usage declarations and bodies. |
| G2 | [§8.2.2.6.5–6, printed 172–173 / PDF 204–205][G2] | Subclassification, typing, subsetting, redefinition, feature-chain and multiplicity productions. |
| G3 | [§8.2.2.10–12, printed 175–176 / PDF 207–208][G3] | Item, part and port productions; implicit conjugated definition and conjugated typing notation. |
| G4 | [§8.2.2.13.1, printed 176 / PDF 208][G4] | Connection declaration with a multiplicity and binary connector ends referencing feature chains. |
| R | [§8.3.12.5–6, printed 294–296 / PDF 326–328][R] | `validatePortDefinitionOwnedUsagesNotComposite`, `validatePortUsageIsReference` and `validatePortUsageNestedUsagesNotComposite`; scoped constraints rather than an unrestricted claim about all nested ports. |

Source review matched the used declaration forms against the listed grammar productions and compared the semantic explanations with the cited prose/examples. It did not resolve names in an implementation, evaluate derived properties or constraints, prove full consistency, or validate conversion or execution. Standard SysML/KerML library specializations remain implicit; implementation handling and availability of those libraries remain untested. No graphical notation or diagram-generation claim is made.

[D]: https://www.omg.org/spec/SysML/2.0/Language/PDF#page=63
[U]: https://www.omg.org/spec/SysML/2.0/Language/PDF#page=72
[N]: https://www.omg.org/spec/SysML/2.0/Language/PDF#page=74
[T]: https://www.omg.org/spec/SysML/2.0/Language/PDF#page=92
[P0]: https://www.omg.org/spec/SysML/2.0/Language/PDF#page=93
[P]: https://www.omg.org/spec/SysML/2.0/Language/PDF#page=95
[C]: https://www.omg.org/spec/SysML/2.0/Language/PDF#page=100
[C2]: https://www.omg.org/spec/SysML/2.0/Language/PDF#page=103
[G1]: https://www.omg.org/spec/SysML/2.0/Language/PDF#page=201
[G2]: https://www.omg.org/spec/SysML/2.0/Language/PDF#page=204
[G3]: https://www.omg.org/spec/SysML/2.0/Language/PDF#page=207
[G4]: https://www.omg.org/spec/SysML/2.0/Language/PDF#page=208
[R]: https://www.omg.org/spec/SysML/2.0/Language/PDF#page=326
