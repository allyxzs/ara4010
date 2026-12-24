# Contributing to ARA 4010

Thanks for helping the Planner · Graduation celebrations agent grow!

## Ground rules

- **Crystal first:** core logic belongs in `src/ara4010.cr`; keep it deterministic and covered by `spec/ara4010_spec.cr`.
- **Local-first:** no trackers, no required accounts, no network calls in `index.html`.
- **Trilingual:** user-facing text ships in English, Português (BR) and Español together.
- **Small commits:** one clear change per commit, imperative subject line.

## Development

```sh
crystal spec          # Crystal specs
crystal run src/demo.cr
node tests/run.mjs    # page/structure checks
```

Open `index.html` in a browser to try the agent page. CI runs the same checks on every push and pull request.

## Pull requests

1. Fork and branch from `main`.
2. Add or update specs/tests for behaviour changes.
3. Update `CHANGELOG.md` and, when relevant, `docs/guide.md` / `examples/scenarios.md` in all three languages.
4. Describe what changed and how you verified it.

## Português (BR)

Contribuições são bem-vindas: lógica principal em Crystal, tudo local-first e textos sempre nos três idiomas (EN/PT-BR/ES). Rode `crystal spec` e `node tests/run.mjs` antes de abrir o PR.

## Español

Las contribuciones son bienvenidas: lógica principal en Crystal, todo local-first y textos siempre en los tres idiomas (EN/PT-BR/ES). Ejecuta `crystal spec` y `node tests/run.mjs` antes de abrir el PR.
