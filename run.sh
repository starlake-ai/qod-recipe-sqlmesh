#!/usr/bin/env bash
# SQLMesh builds the tables, Quack on Demand serves them.
#   ./run.sh        build, serve, query
#   ./run.sh stop   stop the recipe's gateway
set -euo pipefail
cd "$(dirname "$0")"

RECIPE_TOOL=sqlmesh
RECIPE_LABEL="SQLMesh"
SERVE_TARGET=out/warehouse.duckdb

build_pipeline() {
  # SQLMesh's logs and cache go under out/ too, never in the repo.
  export RECIPE_WAREHOUSE="$PWD/out/warehouse.duckdb" RECIPE_SQLMESH_CACHE="$PWD/out/sqlmesh/cache"
  uv run --quiet sqlmesh -p pipeline --log-file-dir "$PWD/out/sqlmesh/logs" plan --auto-apply --no-prompts >out/sqlmesh.log 2>&1 \
    || { tail -n 30 out/sqlmesh.log >&2; die 1 "sqlmesh plan failed (full log: out/sqlmesh.log)"; }
}

# shellcheck source=lib/recipe.sh
source lib/recipe.sh
recipe_main "$@"
