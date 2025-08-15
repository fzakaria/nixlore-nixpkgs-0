From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql_18: 18beta2 -> 18beta3
Date: Fri, 15 Aug 2025 06:25:57 +0000
Message-ID: <433763.c3190754405@nixpkgs.nixlore.dev>
In-Reply-To: <433763@nixpkgs.nixlore.dev>
References: <433763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433763#issuecomment-3190754405
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433763`
Commit: `bbf9090e6eb8828aa15cc31a13b1dff484691fec`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- postgresql18Packages.timescaledb_toolkit

  :white_check_mark: 56 packages built:

- postgresql18Packages.anonymizer
- postgresql18Packages.apache_datasketches
- postgresql18Packages.h3-pg
- postgresql18Packages.hypopg
- postgresql18Packages.ip4r
- postgresql18Packages.jsonb_deep_sum
- postgresql18Packages.omnigres
- postgresql18Packages.periods
- postgresql18Packages.pg-gvm
- postgresql18Packages.pg-semver
- postgresql18Packages.pg_byteamagic
- postgresql18Packages.pg_hll
- postgresql18Packages.pg_libversion
- postgresql18Packages.pg_net
- postgresql18Packages.pg_partman
- postgresql18Packages.pg_rational
- postgresql18Packages.pg_relusage
- postgresql18Packages.pg_repack
- postgresql18Packages.pg_roaringbitmap
- postgresql18Packages.pg_safeupdate
- postgresql18Packages.pg_similarity
- postgresql18Packages.pg_squeeze
- postgresql18Packages.pg_topn
- postgresql18Packages.pg_uuidv7
- postgresql18Packages.pgddl
- postgresql18Packages.pgjwt
- postgresql18Packages.pgmq
- postgresql18Packages.pgrouting
- postgresql18Packages.pgsodium
- postgresql18Packages.pgsql-http
- postgresql18Packages.pgtap
- postgresql18Packages.plperl
- postgresql18Packages.plpgsql_check
- postgresql18Packages.plpython3
- postgresql18Packages.plr
- postgresql18Packages.pltcl
- postgresql18Packages.plv8
- postgresql18Packages.postgis
- postgresql18Packages.postgis.doc
- postgresql18Packages.repmgr
- postgresql18Packages.system_stats
- postgresql18Packages.temporal_tables
- postgresql18Packages.tsja
- postgresql18Packages.wal2json
- postgresql_18
- postgresql_18.debug
- postgresql_18.dev
- postgresql_18.doc
- postgresql_18.jit
- postgresql_18.lib
- postgresql_18.man
- postgresql_18.plperl
- postgresql_18.plpython3
- postgresql_18.pltcl
- postgresql_18_jit
- postgresql_18_jit.dev

---
### `aarch64-linux`

  :x: 1 package failed to build:

- postgresql18Packages.timescaledb_toolkit

  :white_check_mark: 56 packages built:

- postgresql18Packages.anonymizer
- postgresql18Packages.apache_datasketches
- postgresql18Packages.h3-pg
- postgresql18Packages.hypopg
- postgresql18Packages.ip4r
- postgresql18Packages.jsonb_deep_sum
- postgresql18Packages.omnigres
- postgresql18Packages.periods
- postgresql18Packages.pg-gvm
- postgresql18Packages.pg-semver
- postgresql18Packages.pg_byteamagic
- postgresql18Packages.pg_hll
- postgresql18Packages.pg_libversion
- postgresql18Packages.pg_net
- postgresql18Packages.pg_partman
- postgresql18Packages.pg_rational
- postgresql18Packages.pg_relusage
- postgresql18Packages.pg_repack
- postgresql18Packages.pg_roaringbitmap
- postgresql18Packages.pg_safeupdate
- postgresql18Packages.pg_similarity
- postgresql18Packages.pg_squeeze
- postgresql18Packages.pg_topn
- postgresql18Packages.pg_uuidv7
- postgresql18Packages.pgddl
- postgresql18Packages.pgjwt
- postgresql18Packages.pgmq
- postgresql18Packages.pgrouting
- postgresql18Packages.pgsodium
- postgresql18Packages.pgsql-http
- postgresql18Packages.pgtap
- postgresql18Packages.plperl
- postgresql18Packages.plpgsql_check
- postgresql18Packages.plpython3
- postgresql18Packages.plr
- postgresql18Packages.pltcl
- postgresql18Packages.plv8
- postgresql18Packages.postgis
- postgresql18Packages.postgis.doc
- postgresql18Packages.repmgr
- postgresql18Packages.system_stats
- postgresql18Packages.temporal_tables
- postgresql18Packages.tsja
- postgresql18Packages.wal2json
- postgresql_18
- postgresql_18.debug
- postgresql_18.dev
- postgresql_18.doc
- postgresql_18.jit
- postgresql_18.lib
- postgresql_18.man
- postgresql_18.plperl
- postgresql_18.plpython3
- postgresql_18.pltcl
- postgresql_18_jit
- postgresql_18_jit.dev

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- postgresql18Packages.pg_hll

  :white_check_mark: 51 packages built:

- postgresql18Packages.anonymizer
- postgresql18Packages.apache_datasketches
- postgresql18Packages.h3-pg
- postgresql18Packages.hypopg
- postgresql18Packages.ip4r
- postgresql18Packages.jsonb_deep_sum
- postgresql18Packages.omnigres
- postgresql18Packages.periods
- postgresql18Packages.pg-semver
- postgresql18Packages.pg_byteamagic
- postgresql18Packages.pg_libversion
- postgresql18Packages.pg_net
- postgresql18Packages.pg_partman
- postgresql18Packages.pg_rational
- postgresql18Packages.pg_relusage
- postgresql18Packages.pg_repack
- postgresql18Packages.pg_roaringbitmap
- postgresql18Packages.pg_safeupdate
- postgresql18Packages.pg_similarity
- postgresql18Packages.pg_squeeze
- postgresql18Packages.pg_topn
- postgresql18Packages.pg_uuidv7
- postgresql18Packages.pgddl
- postgresql18Packages.pgjwt
- postgresql18Packages.pgmq
- postgresql18Packages.pgrouting
- postgresql18Packages.pgsodium
- postgresql18Packages.pgsql-http
- postgresql18Packages.pgtap
- postgresql18Packages.plperl
- postgresql18Packages.plpgsql_check
- postgresql18Packages.plpython3
- postgresql18Packages.plr
- postgresql18Packages.pltcl
- postgresql18Packages.postgis
- postgresql18Packages.postgis.doc
- postgresql18Packages.repmgr
- postgresql18Packages.system_stats
- postgresql18Packages.temporal_tables
- postgresql18Packages.wal2json
- postgresql_18
- postgresql_18.dev
- postgresql_18.doc
- postgresql_18.jit
- postgresql_18.lib
- postgresql_18.man
- postgresql_18.plperl
- postgresql_18.plpython3
- postgresql_18.pltcl
- postgresql_18_jit
- postgresql_18_jit.dev

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- postgresql18Packages.pg_hll

  :white_check_mark: 51 packages built:

- postgresql18Packages.anonymizer
- postgresql18Packages.apache_datasketches
- postgresql18Packages.h3-pg
- postgresql18Packages.hypopg
- postgresql18Packages.ip4r
- postgresql18Packages.jsonb_deep_sum
- postgresql18Packages.omnigres
- postgresql18Packages.periods
- postgresql18Packages.pg-semver
- postgresql18Packages.pg_byteamagic
- postgresql18Packages.pg_libversion
- postgresql18Packages.pg_net
- postgresql18Packages.pg_partman
- postgresql18Packages.pg_rational
- postgresql18Packages.pg_relusage
- postgresql18Packages.pg_repack
- postgresql18Packages.pg_roaringbitmap
- postgresql18Packages.pg_safeupdate
- postgresql18Packages.pg_similarity
- postgresql18Packages.pg_squeeze
- postgresql18Packages.pg_topn
- postgresql18Packages.pg_uuidv7
- postgresql18Packages.pgddl
- postgresql18Packages.pgjwt
- postgresql18Packages.pgmq
- postgresql18Packages.pgrouting
- postgresql18Packages.pgsodium
- postgresql18Packages.pgsql-http
- postgresql18Packages.pgtap
- postgresql18Packages.plperl
- postgresql18Packages.plpgsql_check
- postgresql18Packages.plpython3
- postgresql18Packages.plr
- postgresql18Packages.pltcl
- postgresql18Packages.postgis
- postgresql18Packages.postgis.doc
- postgresql18Packages.repmgr
- postgresql18Packages.system_stats
- postgresql18Packages.temporal_tables
- postgresql18Packages.wal2json
- postgresql_18
- postgresql_18.dev
- postgresql_18.doc
- postgresql_18.jit
- postgresql_18.lib
- postgresql_18.man
- postgresql_18.plperl
- postgresql_18.plpython3
- postgresql_18.pltcl
- postgresql_18_jit
- postgresql_18_jit.dev

---

Error logs: `x86_64-linux`

postgresql18Packages.timescaledb_toolkit
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/timescaledb_toolkit-1.21.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargo-pgrx buildPhase
error: unexpected argument '--pg18' found

  tip: a similar argument exists: '--pg17'

Usage: cargo pgrx init <--pg12 <PG12>|--pg13 <PG13>|--pg14 <PG14>|--pg15 <PG15>|--pg16 <PG16>|--pg17 <PG17>|--base-port <BASE_PORT>|--base-testing-port <BASE_TESTING_PORT>|--configure-flag <CONFIGURE_FLAG>|--valgrind|--jobs <JOBS>>

For more information, try '--help'.</pre>

---

Error logs: `aarch64-linux`

postgresql18Packages.timescaledb_toolkit
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/timescaledb_toolkit-1.21.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Executing cargo-pgrx buildPhase
error: unexpected argument '--pg18' found

  tip: a similar argument exists: '--pg17'

Usage: cargo pgrx init <--pg12 <PG12>|--pg13 <PG13>|--pg14 <PG14>|--pg15 <PG15>|--pg16 <PG16>|--pg17 <PG17>|--base-port <BASE_PORT>|--base-testing-port <BASE_TESTING_PORT>|--configure-flag <CONFIGURE_FLAG>|--valgrind|--jobs <JOBS>>

For more information, try '--help'.</pre>

---

Error logs: `x86_64-darwin`

postgresql18Packages.pg_hll
<pre>  130 | bool ForceGroupAgg = false;
      |      ^
src/hll.c:130:1: note: declare 'static' if the variable is not intended to be used outside of this translation unit
  130 | bool ForceGroupAgg = false;
      | ^
/nix/store/qbf7hqhchdjwj4ikpxm42ld1cwpi44zh-clang-wrapper-19.1.7/resource-root/include/stdbool.h:24:14: note: expanded from macro 'bool'
   24 | #define bool _Bool
      |              ^
src/hll.c:2056:74: error: format specifies type 'long' but the argument has type 'int64' (aka 'long long') [-Werror,-Wformat]
 2056 |                  errmsg("expthresh modifier must be between -1 and %ld", expthresh_max)));
      |                                                                    ~~~   ^~~~~~~~~~~~~
      |                                                                    %lld
/nix/store/anqk6i9vq6d660rphb4rvwga6dqakrgb-postgresql-18beta2-dev/include/server/utils/elog.h:164:37: note: expanded from macro 'ereport'
  164 |         ereport_domain(elevel, TEXTDOMAIN, __VA_ARGS__)
      |                                            ^~~~~~~~~~~
/nix/store/anqk6i9vq6d660rphb4rvwga6dqakrgb-postgresql-18beta2-dev/include/server/utils/elog.h:147:4: note: expanded from macro 'ereport_domain'
  147 |                         __VA_ARGS__, errfinish(__FILE__, __LINE__, __func__); \
      |                         ^~~~~~~~~~~
1 warning and 1 error generated.
make: *** [<builtin>: src/hll.o] Error 1</pre>

---

Error logs: `aarch64-darwin`

postgresql18Packages.pg_hll
<pre>  130 | bool ForceGroupAgg = false;
      |      ^
src/hll.c:130:1: note: declare 'static' if the variable is not intended to be used outside of this translation unit
  130 | bool ForceGroupAgg = false;
      | ^
/nix/store/yr2068d9m3nsc3g5gbjgj1n3fbr9rb89-clang-wrapper-19.1.7/resource-root/include/stdbool.h:24:14: note: expanded from macro 'bool'
   24 | #define bool _Bool
      |              ^
src/hll.c:2056:74: error: format specifies type 'long' but the argument has type 'int64' (aka 'long long') [-Werror,-Wformat]
 2056 |                  errmsg("expthresh modifier must be between -1 and %ld", expthresh_max)));
      |                                                                    ~~~   ^~~~~~~~~~~~~
      |                                                                    %lld
/nix/store/wdwd6fyr1kc62ww95nakbwpirbryx7sr-postgresql-18beta2-dev/include/server/utils/elog.h:164:37: note: expanded from macro 'ereport'
  164 |         ereport_domain(elevel, TEXTDOMAIN, __VA_ARGS__)
      |                                            ^~~~~~~~~~~
/nix/store/wdwd6fyr1kc62ww95nakbwpirbryx7sr-postgresql-18beta2-dev/include/server/utils/elog.h:147:4: note: expanded from macro 'ereport_domain'
  147 |                         __VA_ARGS__, errfinish(__FILE__, __LINE__, __func__); \
      |                         ^~~~~~~~~~~
1 warning and 1 error generated.
make: *** [<builtin>: src/hll.o] Error 1</pre>
