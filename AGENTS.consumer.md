# routekit

## Generate

```ts
import { emitRoutes, r } from 'routekit/emit';

await emitRoutes({
  routes: [r('/', '"home"'), r('/users/:id', '"user"'), r('/files/*path', '"file"')],
  path: './src/routes.ts',
});
```

- State = raw code, inserted verbatim: `'"home"'` → `"home"`, `'h.home'` → `h.home`, `42` → `42`.
- Re-run on route change. Never hand-edit the generated file.
- Omit `path` → returns `FlatTree` instead of writing a file.

## Match

```ts
const match = routeMatch('/users/42');
match?.state; // matched route's state, or null if none
match?.vars; // captured values, in order, unnamed
```

## Syntax

- `/about` — static
- `:id` — one segment
- `*path` — rest of path, last segment only
- Must start with `/`; `:var`/`*catch-all` require a name; violations throw at generate time.

## Precedence / caveats

- Static > `:var` > `*catch-all`.
- No trailing-slash normalization: `/users` ≠ `/users/`.
- Empty `:var` segment: no match (`/users/:id` rejects `/users/`).
- Catch-all at trailing slash captures `""` (`/files/*path` matches `/files/`).
- Duplicate path: last state wins.

## Reference

- Handler dispatch: `docs/best-practices.md`.
- Types: `dist/index.d.ts`, `dist/emit.d.ts`.
