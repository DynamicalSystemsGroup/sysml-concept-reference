# SysML v1 to v2 migration crosswalk

Checked 2026-12-10. This selected crosswalk connects formal transformation rules to target concepts and proposed preservation observations. It is specification research, not a converter coverage report. **No model, converter, parser, solver or simulation was run for this contribution.**

## Sources and evidence boundary

The mapping baseline is **OMG SysML 2.0, Part 2: SysML v1 to SysML v2 Transformation, formal/2026-03-03**, whose cover date is September 2025. Its source scope is **SysML 1.7** (§1, [physical PDF p. 33][T-scope]). All PDF page numbers below are **one-based physical pages**, not printed labels.

Selected clauses were checked in the cached 661-page formal PDF distributed at [release commit `9baca590…`][T-copy]; SHA-256 `64366027dfef1ab630f741884695a68471939fcf68c3c7d874790d2c86ea518c`. Its cover identifies the formal edition above. The official OMG URLs below locate those clauses; byte identity with an official download was not established. The normative [transformation XMI][T-xmi] was not independently audited. Later incremental release PDFs are not substituted for this baseline.

Target-language references use **Part 1: Language Specification, formal/2026-03-02, March 2026**, also checked in the repository's cached source. The contextual-modeling comparison uses **SysML 1.7, formal/24-01-07, January 2024**, checked in a retained OMG-authored PDF. These are separate specifications with separate roles.

Keep four conclusions separate:

1. **Mapping specified:** a detailed rule exists and its filters and inherited mappings apply. Part 2 permits partial conformance for an identified subset; mappings can depend on one another. A v2 language tool need not implement this transformation (§2, [p. 35][T-conformance]).
2. **Implementation evidenced:** identify a particular tool revision, its documented or inspected translation, and any retained run. Documentation, source inspection and observed output provide different evidence. This note establishes no current converter conformance.
3. **Meaning preserved:** compare the facts needed for an engineering question, including contextual identity, values and behavior. A created target element or accepted syntax is insufficient.
4. **Redesign chosen:** record intentional changes to decomposition, interfaces, subjects, constraints or analyses separately from the direct transformation. A useful redesign is not automatically an equivalent translation.

## Selected rule-to-concept crosswalk

The final column proposes observations; it does not report passing checks. Read inherited rules and filters along with the named rule.

| v1 source construct | Exact Part 2 rule and locator | v2 target concept | Preservation observation |
| --- | --- | --- | --- |
| Block | §7.8.4.3.3 `Block_Mapping`, [p. 555][T-block] | [PartDefinition](../concepts/part-definition.md) | Preserve reusable type identity and inherited features separately from contextual uses. A definition is not a single runtime object. |
| Block-typed part or reference property | §7.8.4.3.13 `PartProperty_Mapping`, [pp. 562–563][T-part]; inherits `PropertyTypedByClassInterface_Mapping`. The filter excludes ports and association-owned ends. | [PartUsage](../concepts/part-usage.md), composite or referential | Source `Property::isComposite` determines target composition. Both an owned part and a reference part remain PartUsage; declaration nesting alone cannot decide value ownership or lifetime. |
| Property typing, subsetting, default and multiplicity | §7.7.4.2.35 `PropertyCommon_Mapping`, [pp. 322–323][T-property]; §7.7.4.2.36 `PropertySubsetting_Mapping`, [pp. 323–324][T-property-rules] | FeatureTyping, Subsetting, value and multiplicity relationships on the mapped feature | Compare explicit and effective bounds, subsetted identities, defaults, composition and derivation. Keep typing, subsetting and redefinition distinct; matching names are not evidence of replacement. |
| Requirement, including nested requirements | §7.8.8.3.17 `Requirement_Mapping`, [pp. 637–638][T-requirement]; §7.8.8.3.18–21, [pp. 639–641][T-requirement-body] | RequirementUsage with `reqId`, Documentation and a subject ReferenceUsage/membership | Preserve identifier, text and hierarchy. The generated subject does not recover an engineering subject absent from v1; the subject rules explicitly describe it as unused. Text retention does not create a formal requirement predicate. |
| Satisfy / Verify | §7.8.8.3.22 `Satisfy_Mapping`, [p. 641 onward][T-satisfy]; §7.8.8.3.49 `Verify_Mapping`, [pp. 660–661][T-verify] | SatisfyRequirementUsage / RequirementVerificationMembership | Resolve the satisfying definition or contextual property and the verified requirement/objective. A relationship is not proof that a requirement holds or that a test ran. `Copy` remains outside the specified mapping (§7.8.8.2, [p. 627][T-copy-gap]). |
| Interface block and typed proxy port | §7.8.7.3.16 `InterfaceBlock_Mapping`, [p. 623][T-interface]; §7.7.12.2.36 `Port_Mapping`, [pp. 489–490][T-port] | PortDefinition and [PortUsage](../concepts/port-usage.md) | The proxy port uses the general port mapping; there is no separately named `ProxyPort_Mapping` in this section. Compare actual target typing, nested features and endpoint context rather than port glyphs. |
| Typed or untyped full port | §7.8.7.3.7 `FullPort_Mapping`, [p. 617][T-full]; §7.8.7.3.15 `FullPortUntyped_Mapping`, [p. 622][T-full-untyped]; common rules §7.8.7.3.2, [p. 613][T-full-common] | **PartUsage**, with `SysMLv1Library::PortData` metadata marking `isFullPort` | Preserve part semantics, typing, composition, multiplicity and compatibility-library identity. Replacing this result with a v2 port is an explicit redesign requiring its own justification. |
| Original/conjugated interface definitions | §7.8.7.3.3 `ConjugatedPortDefinition_Mapping`, [pp. 613–614][T-conjugated]; §7.8.7.3.18 `InterfaceBlockOwningMembership_Mapping`, [pp. 624–625][T-conjugated-owner]; §7.8.7.3.20 `PortConjugation_Mapping`, [pp. 625–626][T-conjugation] | Owned ConjugatedPortDefinition and PortConjugation associated with the PortDefinition | Verify the original/conjugated pair and each endpoint's actual typing. Target conjugation reverses `in`/`out` and retains `inout` (Part 1 §7.12.3, [p. 95][L-ports]); generated definitions alone do not prove correct connected directions. |
| Explicit v1 `~InterfaceBlock` | §7.8.7.3.17 `InterfaceBlockConjugated_Mapping`, [pp. 623–624][T-interface] | PortDefinition with a `c` name prefix in the specified translation | Distinguish this source construct's naming rule from target conjugated typing. A `c` prefix or a displayed tilde alone does not prove the effective interface directions. |
| Connector with nested endpoint path | §7.7.12.2.14 `Connector_Mapping`, [p. 474][T-connector]; §7.7.12.2.13 `ConnectionEndToSubsetting_Mapping` and .18–19 `ConnectorEndToSubsettedFeature_Mapping` / `ConnectorEndToSubsettedFeatureMembership_Mapping`, [pp. 473–478][T-path] | [ConnectionUsage](../concepts/connection-usage.md), end features, Subsetting and FeatureChaining | Compare the ordered `propertyPath` followed by the endpoint `role`, resolving every step in its context. §7.8.4.2 ([p. 553][T-gaps]) needs no separate NestedConnectorEnd mapping because the target already supports the concept. Connectivity does not establish payload flow or temporal transfer. |
| Value type, quantity kind and unit | §7.8.4.3.15 `ValueType_Mapping`; §7.8.4.3.14.2.1–2 `UnitAndQuantityKind`, [p. 564][T-units] | ValueType → AttributeDefinition; **quantity-kind and unit mappings unspecified** | Check dimensions, measurement reference, scale/offset and equation compatibility independently. The Unit paragraph repeats the QuantityKind wording; retain this source defect rather than inventing a unit rule. A retained number or unit tag is insufficient. |

## Structural assumptions to avoid

Use the [property rules](property-rules.md) and [parts-and-ports explanation](../parts-and-ports.md) to keep metamodel declaration bounds, source serialization defaults and modeled usage multiplicity separate. Part 1 §7.6.3 ([pp. 72–74][L-usages]) gives an unconstrained effective default of `[0..*]`, subject to inherited constraints. The tighter implicit `[1..1]` requires the specified usage kind, ownership by a definition/usage, and no explicit owned subsetting/redefinition. Owned declaration, composite values and graphical containment are separate observations; directed usages are referential.

V1 already supports contextual initial values (§8.3.1.2.8, [physical p. 74][V1-context]) and property-specific types (§8.3.2.12, [p. 92][V1-types]). However, Part 2 leaves PropertySpecificType, BoundReference, DistributedProperty, EndPathMultiplicity and ParticipantProperty mappings unspecified (§7.8.4.2, [p. 553][T-gaps]). Thus contextual remodeling in v2 can be valuable without proving that v1 lacked contextual modeling or that every such source mechanism has an automated mapping.

The [contextual ports companion example](../examples/contextual-ports.md) supplies a target-side setting for observations about reuse, specialization, conjugation and endpoints. Retain its separate source-review/engine-check status; a handwritten v2 example is not a machine-produced migration result or evidence of a paired v1 input.

## Behavior and quantity limits can affect a structural slice

- **Nested-port behavior:** §7.8.7.2 ([p. 612][T-nested-behavior]) leaves AddFlowPropertyValueOnNestedPortAction, ChangeStructuralFeatureEvent, InvocationOnNestedPortAction and TriggerOnNestedPort unspecified. Do not infer their preservation from successful port/connector creation.
- **Triggers and work performed:** §7.7.2.3.1.2 `AcceptEventAction_Mapping` ([p. 118][T-accept]) translates only the first trigger and ignores additional triggers. §7.7.2.2 ([pp. 116–117][T-actions]) describes empty-action treatments for several source actions, including ReplyAction and ReclassifyObjectAction. Retained connections can therefore conceal missing behavior.
- **Quantitative timing:** §7.8.2.3.8 `RateMetadataUsage_Mapping` ([pp. 530–531][T-rate]) represents Rate/Continuous/Discrete as metadata but does not support the rate instance value. NoBuffer/Overwrite mappings remain unspecified (§7.8.2.2, [p. 525][T-buffer]); duration/time constraints, intervals and observations have gaps (§7.7.14.2, [p. 503][T-time]). Neither a rate marker nor a structurally connected interface establishes a simulation contract.

These are selected formal mapping boundaries, not an assertion that behavior has no mappings or that a particular implementation cannot provide additional translations.

## Record each migration attempt

Before claiming preservation, retain an inspectable record containing:

1. The engineering question, expected observations and source clauses; include deliberate changes that should fail the observations.
2. Exact v1 input bytes/hashes, export format/version, dependencies, applied profiles and library versions; distinguish unavailable resources from absent content.
3. Converter source revision, build provenance, binary hash/reported revision, invocation and environment. **A checkout's documentation does not establish the behavior of an installed binary built from a different revision.** Establish their correspondence or report the mismatch explicitly.
4. Exit status, complete diagnostics and mapped/approximated/unmapped/skipped classifications, with unaccounted input visible. Tool classifications need independent interpretation.
5. Unedited machine output and hashes, source-to-target correspondence, target engine/library identities, and observation-specific expected/actual results: identities, hierarchy, bounds, specialization, endpoint paths, direction and units; traces or analysis results where the question requires them.
6. A separately retained native-v2 alternative, rationale for intentional differences, unresolved observations and reviewer disposition.

A parser pass establishes syntax acceptance by that parser; a rendering establishes a particular presentation. Neither establishes semantic equivalence. This contribution supplies proposed observations and source verification only.

[T-copy]: https://github.com/Systems-Modeling/SysML-v2-Release/blob/9baca5908ca28b53da085de69336fde48420ea8f/doc/2b-SysML_v1_to_v2_Transformation.pdf
[T-xmi]: https://www.omg.org/spec/SysML/20250201/SysMLv1Tov2.xmi
[T-scope]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=33
[T-conformance]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=35
[T-block]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=555
[T-part]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=562
[T-property]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=322
[T-property-rules]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=323
[T-requirement]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=637
[T-requirement-body]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=639
[T-satisfy]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=641
[T-verify]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=660
[T-copy-gap]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=627
[T-interface]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=623
[T-port]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=489
[T-full]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=617
[T-full-untyped]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=622
[T-full-common]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=613
[T-conjugated]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=613
[T-conjugated-owner]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=624
[T-conjugation]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=625
[T-connector]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=474
[T-path]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=473
[T-gaps]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=553
[T-units]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=564
[T-nested-behavior]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=612
[T-accept]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=118
[T-actions]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=116
[T-rate]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=530
[T-buffer]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=525
[T-time]: https://www.omg.org/spec/SysML/2.0/Transformation/PDF#page=503
[L-usages]: https://www.omg.org/spec/SysML/2.0/Language/PDF#page=72
[L-ports]: https://www.omg.org/spec/SysML/2.0/Language/PDF#page=95
[V1-context]: https://www.omg.org/spec/SysML/1.7/PDF#page=74
[V1-types]: https://www.omg.org/spec/SysML/1.7/PDF#page=92
