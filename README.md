# JavaScript_CommerceFlow-Retail-Platform

**Project:** CommerceFlow Retail Platform  
**Language:** JavaScript  
**Branch:** `JavaScript_FE_V12_BE_V18`  
**Frontend version:** 12  
**Backend version:** 18

## Reference URLs

- `frontend_url`: https://github.com/one-aalam/awesome-svelte-kit
- `backend_url`: https://github.com/fastify/aws-lambda-fastify
- Frontend component: CommerceFlow Storefront (SvelteKit)
- Backend component: CommerceFlow Orders API (Fastify)

## Layout

- `frontend_javascript/` — frontend service
- `backend_javascript/` — backend API

## How to run (backend → frontend pipeline)

1. Start the backend in `backend_javascript/` (see that module's README / start script).
2. Start the frontend in `frontend_javascript/`.
3. Confirm the frontend successfully receives data from the backend endpoint.

## Tools

Each module has `run_tools.ps1` / `run_tools.sh` that invokes the Scenario 2 tool set and writes artifacts under `tool-output/`. Failures abort with the tool name — they do not silently skip.

Tools for this language (12):
- debtmap (verified: UNRESOLVED)
- cccc (verified: 0.140)
- Dolos (verified: UNRESOLVED)
- oxlint (verified: 20)
- OpenGrep (verified: N/A (language/runtime-version agnostic))
- trivy (verified: 18)
- monocart-coverage-reports (verified: 20)
- gutcheck (verified: 20)
- CodeQL (verified: 20)
- knip (verified: 20)
- Opengrep (verified: N/A (language/runtime-version agnostic))
- Git-Spark (verified: 20)
