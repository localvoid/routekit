# Best practices

## Handler dispatch

```ts
// handlers.ts
export type RouteHandler = (vars: string[]) => void;

export const home: RouteHandler = () => {};
export const dashboard: RouteHandler = () => {};
```

```ts
// gen-routes.ts
await emitRoutes({
  routes: [r('/', 'h.home'), r('/dashboard', 'h.dashboard')],
  path: './src/routes/match.ts',
  prelude: `import * as h from './handlers.js';`,
  type: 'h.RouteHandler',
});
```

```ts
const match = routeMatch('/dashboard');
if (match !== null) {
  match.state(match.vars);
}
```

- State = handler expression; evaluated in the generated module's scope.
- `prelude` supplies imports used by state expressions.
- `type` annotates `routeMatch`'s return, so `match.state` is typed as the handler.
- Check `match !== null` before dispatching.
