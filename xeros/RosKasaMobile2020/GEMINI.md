# Delphi Project Roadmap: [Project Name] - Windows Optimization

## Context: Platform Split
- This project was originally Multi-Platform but is now **Windows Only**.
- An independent Android app exists elsewhere; this codebase no longer needs to support Android logic.

## Phase 1: Conditional Directive Cleanup
- **Goal:** Remove all redundant Android-specific code.
- **Action:** Scan all `.pas` files in the **project root** only.
- **Instruction:** Delete blocks wrapped in `{$IFDEF ANDROID}`, `{$IF ANDROID}`, '{$IF DEFINED(IOS) or DEFINED(ANDROID)}' and corresponding `{$ENDIF}`. 
- **Safety:** Ensure the `{$ELSE}` blocks (the Windows logic) are preserved and promoted to the main code flow.

## Phase 2: Structural Audit (Non-Destructive)
- **Goal:** Propose improvements for readability and performance.
- **Instruction:** Analyze units for "spaghetti" logic resulting from years of upgrades.
- **Constraint:** **DO NOT** apply "Modern Delphi 13" syntax (like Ternary operators) during this phase. Stick to standard, high-quality Object Pascal that is easy for a human to verify.

## Phase 3: Dead Code Detection
- **Goal:** Identify unused methods.
- **Action:** Compare method declarations in the `interface` section against actual calls in the `implementation`. 
- **Instruction:** Mark methods that appear to be orphans with a comment: `// TODO: Potential Dead Code - Verify usage`.

## Phase 4: Module-by-Module Optimization
- **Goal:** Step-by-step verification.
- **Protocol:** Process only ONE unit at a time.
- **Verification:** After each module, provide a summary of changes so I can run a `dcc32` build and test the live app functionality before moving to the next unit.