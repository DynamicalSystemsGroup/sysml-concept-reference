# SysML concepts and components

Look up SysML concepts, their properties and relationships, or borrow graphical components for your own modeling tools. Choose the path that fits what you want to do.

## Start with the foundations

Use [Understand parts and ports](../docs/parts-and-ports.md) to connect definitions, usages, ownership, composition and notation through one assembly example, then follow the detailed profiles.

The first slice separates four mechanisms that can otherwise look like “containment”: **model ownership**, **namespace membership**, **feature context**, and **composition versus reference**.

Browse 18 focus concepts and eight supporting ancestors. Inspect 181 property declarations, normalized bounds and defaults, effective inheritance and original source links.

Start with [PartUsage](../docs/concepts/part-usage.md), [PartDefinition](../docs/concepts/part-definition.md), [PortUsage](../docs/concepts/port-usage.md), [PortDefinition](../docs/concepts/port-definition.md) and [ConnectionUsage](../docs/concepts/connection-usage.md): source-checked draft profiles connecting properties, relationships, examples and representative graphical notation to evidence.

## Borrow the SVG components

If you are building a renderer or modeling interface, use the [SVG shape library](../docs/svg-shapes.html) to download reusable parts, ports and connections. Transparent assets, editable labels, attachment coordinates and a symbol sprite are available under Apache 2.0.

## Track graphical notation coverage

The [notation dashboard](../docs/notation-coverage.md) indexes 192 labeled source cells and 639 graphical grammar production occurrences. It links the grouped notation records to their sources and tracks illustration scope separately from indexing. These are source-unit counts, not unique-symbol counts. The [parts-and-ports audit](../docs/parts-ports-notation-audit.md) records each selected alternative and its rendering support or explicit deferral.

## Read the evidence

| Guide | What you will find |
|---|---|
| [RDF inventory guide](../docs/rdf-inventory.md) | How the catalogue is structured, queried, validated and reproduced |
| [Official specification sources](../docs/official-machine-readable-specs.md) | OMG metamodels, JSON schemas, library archives and version caveats |
| [Language research](../docs/language-research.md) | The earlier PDF-derived inventory, semantic distinctions and known gaps |
| [V1-to-v2 migration crosswalk](../docs/research/v1-v2-migration-crosswalk.md) | Formal mapping rules and property-level preservation questions |
| [Contextual reuse and ports example](../docs/examples/contextual-ports.md) | A native-v2 model with explicit expectations for future migration checks |
| [Roadmap](../docs/roadmap.md) | Work toward complete metamodel, syntax, library and semantic coverage |
| [Publishing guide](../docs/publishing.md) | How this GitHub Pages site is built and updated |

## Query and reuse the catalogue

Download the [RDF files and source manifest](../data/), or explore the [saved SPARQL queries](../queries/). Everything is maintained as reviewable files in the [GitHub repository](https://github.com/DynamicalSystemsGroup/sysml-concept-reference).

The catalogue uses RDF for linked records, SHACL for inventory integrity, and SPARQL for exploration. OWL currently describes the catalogue vocabulary; it does not implement SysML semantic reasoning.

## Coverage is explicit

This is an initial research inventory. Representative notation for five profiles has been checked against the official specification. Effective properties account for explicit redefinitions and declaration identity. Constraint bodies are not evaluated, and examples have not been executed. No language completeness or conformance claim is made. See the [coverage limits](../docs/rdf-inventory.md#evidence-limits-and-next-work).
