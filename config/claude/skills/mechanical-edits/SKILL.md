---
name: mechanical-edits
description: "Apply when a task needs the same mechanical edit in about 5 or more places"
---

# Mechanical Edits

When the same edit applies at about 5 or more sites, write a small tool that does the edits.
When each site needs its own decision, use the Edit tool.

For Go source, write the tool in Go with `go/parser`, `go/ast`, `go/token`, `go/format` and `go/types`.
