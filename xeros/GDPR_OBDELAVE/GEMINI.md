# Delphi Project Standards: [Project Name]

## Project Intelligence
- **Source of Truth:** Always parse the `.dpr` (Delphi Project) file first to identify the project's internal and external unit mappings.
- **Layout Mode:** - If no `/src` directory exists, assume a **Flat Layout** where all local units are in the project root.
  - If external paths are listed in the `.dpr`, look for those units in the `extraPaths` defined in `settings.json`.

## Shared Library Architecture
- **Active Contexts:** Access shared units in the following sibling directories:
  - `..\NewLib\`
  - `..\SkupniAndroid\`
  - `..\SkupninewArecept\`
  - `..\RosKasaMobile2020\`
- **Permission Status:** The `C:\xeros\` parent directory is trusted. You have permission to read/write across these library boundaries.

## Modern Delphi 13 Principles
- **Syntax:** Prioritize the **Ternary Operator** (`if then else` expression) for assignments.
- **Safety:** Use `NameOf` for all dynamic logging and exception messaging.
- **Variables:** Use **Inline Variable Declarations** within procedures for better scoping.

## Form & Unit Synchronization
- **Strict Pairing:** Every `.pas` unit representing a Form or DataModule must remain binary-compatible with its `.dfm` (VCL) or `.fmx` (FMX) file.
- **Published Section:** Never manually modify the `published` class section; only edit `private` or `public` visibility blocks.
- **Visual Integrity:** Do not rename components or event handlers in code that are bound to the form file.

## Build & Maintenance
- **Compiler:** Use `dcc32` for Windows 32-bit targets.
- **Exclusions:** Ignore `__history`, `__recovery`, `Win32`, and `Win64` output folders.
- **Memory Management:** Enforce `try...finally` patterns for all manual object allocations.