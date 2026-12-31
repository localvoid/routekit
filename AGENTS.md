# routekit

Client-side routing with code generation.

## Package Structure

```
src/
  index.ts   # Main routing logic (resolve function)
  emit.ts    # Route trie building and serialization
tests/       # Test suite
```

## Commands

- `bun run lint` - Type-aware lint with type checking
- `bun run build` - Build with `tsc -b`
- `bun run test` - Run tests
