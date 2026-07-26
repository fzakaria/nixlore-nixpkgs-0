From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_19: 19beta1 -> 19beta2
Date: Sun, 26 Jul 2026 10:09:41 +0000
Message-ID: <545881.c5083027420@nixpkgs.nixlore.dev>
In-Reply-To: <545881@nixpkgs.nixlore.dev>
References: <545881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545881#issuecomment-5083027420
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545881`
Commit: `742ae9683bbdef4d0ff2b7d444c23a2c03b3a395`

---
### `x86_64-linux`

  :x: 23 packages failed to build:

- postgresql19Packages.anonymizer
- postgresql19Packages.apache_datasketches
- postgresql19Packages.omnigres
- postgresql19Packages.pg_bigm
- postgresql19Packages.pg_cron
- postgresql19Packages.pg_duckdb
- postgresql19Packages.pg_graphql
- postgresql19Packages.pg_hll
- postgresql19Packages.pg_ivm
- postgresql19Packages.pg_search
- postgresql19Packages.pg_similarity
- postgresql19Packages.pg_textsearch
- postgresql19Packages.pg_tle
- postgresql19Packages.pg_topn
- postgresql19Packages.pgroonga
- postgresql19Packages.pgvectorscale
- postgresql19Packages.pgx_ulid
- postgresql19Packages.pointcloud
- postgresql19Packages.repmgr
- postgresql19Packages.rum
- postgresql19Packages.tds_fdw
- postgresql19Packages.temporal_tables
- postgresql19Packages.wal2json

  :white_check_mark: 38 packages built:

- postgresql19Packages.h3-pg
- postgresql19Packages.hypopg
- postgresql19Packages.ip4r
- postgresql19Packages.jsonb_deep_sum
- postgresql19Packages.periods
- postgresql19Packages.pg-gvm
- postgresql19Packages.pg-semver
- postgresql19Packages.pg_background
- postgresql19Packages.pg_byteamagic
- postgresql19Packages.pg_csv
- postgresql19Packages.pg_libversion
- postgresql19Packages.pg_net
- postgresql19Packages.pg_partman
- postgresql19Packages.pg_rational
- postgresql19Packages.pg_relusage
- postgresql19Packages.pg_repack
- postgresql19Packages.pg_roaringbitmap
- postgresql19Packages.pg_safeupdate
- postgresql19Packages.pg_squeeze
- postgresql19Packages.pg_uuidv7
- postgresql19Packages.pgddl
- postgresql19Packages.pgjwt
- postgresql19Packages.pgmq
- postgresql19Packages.pgrouting
- postgresql19Packages.pgsodium
- postgresql19Packages.pgsql-http
- postgresql19Packages.pgtap
- postgresql19Packages.pgvector
- postgresql19Packages.plperl
- postgresql19Packages.plpgsql_check
- postgresql19Packages.plpython3
- postgresql19Packages.plr
- postgresql19Packages.pltcl
- postgresql19Packages.postgis
- postgresql19Packages.system_stats
- postgresql19Packages.tsja
- postgresql_19
- postgresql_19_jit

---
### `aarch64-linux`

  :x: 23 packages failed to build:

- postgresql19Packages.anonymizer
- postgresql19Packages.apache_datasketches
- postgresql19Packages.omnigres
- postgresql19Packages.pg_bigm
- postgresql19Packages.pg_cron
- postgresql19Packages.pg_duckdb
- postgresql19Packages.pg_graphql
- postgresql19Packages.pg_hll
- postgresql19Packages.pg_ivm
- postgresql19Packages.pg_search
- postgresql19Packages.pg_similarity
- postgresql19Packages.pg_textsearch
- postgresql19Packages.pg_tle
- postgresql19Packages.pg_topn
- postgresql19Packages.pgroonga
- postgresql19Packages.pgvectorscale
- postgresql19Packages.pgx_ulid
- postgresql19Packages.pointcloud
- postgresql19Packages.repmgr
- postgresql19Packages.rum
- postgresql19Packages.tds_fdw
- postgresql19Packages.temporal_tables
- postgresql19Packages.wal2json

  :white_check_mark: 38 packages built:

- postgresql19Packages.h3-pg
- postgresql19Packages.hypopg
- postgresql19Packages.ip4r
- postgresql19Packages.jsonb_deep_sum
- postgresql19Packages.periods
- postgresql19Packages.pg-gvm
- postgresql19Packages.pg-semver
- postgresql19Packages.pg_background
- postgresql19Packages.pg_byteamagic
- postgresql19Packages.pg_csv
- postgresql19Packages.pg_libversion
- postgresql19Packages.pg_net
- postgresql19Packages.pg_partman
- postgresql19Packages.pg_rational
- postgresql19Packages.pg_relusage
- postgresql19Packages.pg_repack
- postgresql19Packages.pg_roaringbitmap
- postgresql19Packages.pg_safeupdate
- postgresql19Packages.pg_squeeze
- postgresql19Packages.pg_uuidv7
- postgresql19Packages.pgddl
- postgresql19Packages.pgjwt
- postgresql19Packages.pgmq
- postgresql19Packages.pgrouting
- postgresql19Packages.pgsodium
- postgresql19Packages.pgsql-http
- postgresql19Packages.pgtap
- postgresql19Packages.pgvector
- postgresql19Packages.plperl
- postgresql19Packages.plpgsql_check
- postgresql19Packages.plpython3
- postgresql19Packages.plr
- postgresql19Packages.pltcl
- postgresql19Packages.postgis
- postgresql19Packages.system_stats
- postgresql19Packages.tsja
- postgresql_19
- postgresql_19_jit

---
### `aarch64-darwin`

  :x: 19 packages failed to build:

- postgresql19Packages.apache_datasketches
- postgresql19Packages.omnigres
- postgresql19Packages.pg_bigm
- postgresql19Packages.pg_cron
- postgresql19Packages.pg_duckdb
- postgresql19Packages.pg_hll
- postgresql19Packages.pg_ivm
- postgresql19Packages.pg_rational
- postgresql19Packages.pg_similarity
- postgresql19Packages.pg_textsearch
- postgresql19Packages.pg_tle
- postgresql19Packages.pg_topn
- postgresql19Packages.pgroonga
- postgresql19Packages.pointcloud
- postgresql19Packages.repmgr
- postgresql19Packages.rum
- postgresql19Packages.tds_fdw
- postgresql19Packages.temporal_tables
- postgresql19Packages.wal2json

  :white_check_mark: 35 packages built:

- postgresql19Packages.h3-pg
- postgresql19Packages.hypopg
- postgresql19Packages.ip4r
- postgresql19Packages.jsonb_deep_sum
- postgresql19Packages.periods
- postgresql19Packages.pg-semver
- postgresql19Packages.pg_background
- postgresql19Packages.pg_byteamagic
- postgresql19Packages.pg_csv
- postgresql19Packages.pg_libversion
- postgresql19Packages.pg_net
- postgresql19Packages.pg_partman
- postgresql19Packages.pg_relusage
- postgresql19Packages.pg_repack
- postgresql19Packages.pg_roaringbitmap
- postgresql19Packages.pg_safeupdate
- postgresql19Packages.pg_squeeze
- postgresql19Packages.pg_uuidv7
- postgresql19Packages.pgddl
- postgresql19Packages.pgjwt
- postgresql19Packages.pgmq
- postgresql19Packages.pgrouting
- postgresql19Packages.pgsodium
- postgresql19Packages.pgsql-http
- postgresql19Packages.pgtap
- postgresql19Packages.pgvector
- postgresql19Packages.plperl
- postgresql19Packages.plpgsql_check
- postgresql19Packages.plpython3
- postgresql19Packages.plr
- postgresql19Packages.pltcl
- postgresql19Packages.postgis
- postgresql19Packages.system_stats
- postgresql_19
- postgresql_19_jit

---

Error logs: `x86_64-linux`

postgresql19Packages.anonymizer
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/postgresql_anonymizer-2.4.1-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargo-pgrx buildPhase
error: unexpected argument &#x27;--pg19&#x27; found

  tip: a similar argument exists: &#x27;--pg18&#x27;

Usage: cargo pgrx init --pg18 &lt;PG18&gt;

For more information, try &#x27;--help&#x27;.</pre>

postgresql19Packages.apache_datasketches
<pre>src/cpc_sketch_pg_functions.c:30:16: warning: no previous extern declaration for non-static variable &#x27;CPC_DEFAULT_LG_K&#x27; [-Wmissing-variable-declarations]
   30 | const unsigned CPC_DEFAULT_LG_K = 11;
      |                ^
src/cpc_sketch_pg_functions.c:30:7: note: declare &#x27;static&#x27; if the variable is not intended to be used outside of this translation unit
   30 | const unsigned CPC_DEFAULT_LG_K = 11;
      |       ^
src/cpc_sketch_pg_functions.c:96:50: error: incompatible integer to pointer conversion passing &#x27;Datum&#x27; (aka &#x27;unsigned long&#x27;) to parameter of type &#x27;const void *&#x27; [-Wint-conversion]
   96 |     cpc_sketch_update(stateptr-&gt;ptr, VARDATA_ANY(element), VARSIZE_ANY_EXHDR(element));
      |                                                  ^~~~~~~
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/varatt.h:486:25: note: passing argument to parameter &#x27;PTR&#x27; here
  486 | VARDATA_ANY(const void *PTR)
      |                         ^
src/cpc_sketch_pg_functions.c:96:78: error: incompatible integer to pointer conversion passing &#x27;Datum&#x27; (aka &#x27;unsigned long&#x27;) to parameter of type &#x27;const void *&#x27; [-Wint-conversion]
   96 |     cpc_sketch_update(stateptr-&gt;ptr, VARDATA_ANY(element), VARSIZE_ANY_EXHDR(element));
      |                                                                              ^~~~~~~
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/varatt.h:472:31: note: passing argument to parameter &#x27;PTR&#x27; here
  472 | VARSIZE_ANY_EXHDR(const void *PTR)
      |                               ^
3 warnings and 2 errors generated.
make: *** [&lt;builtin&gt;: src/cpc_sketch_pg_functions.o] Error 1</pre>

postgresql19Packages.omnigres
<pre>Copying src/omni_python.egg-info to build/bdist.linux-x86_64/wheel/./omni_python-0.1.0-py3.14.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/omni_python-0.1.0.dist-info/WHEEL
creating &#x27;/build/source/build/languages/python/omni_python/dist/.tmp-i74a15xd/omni_python-0.1.0-py3-none-any.whl&#x27; and adding &#x27;build/bdist.linux-x86_64/wheel&#x27; to it
adding &#x27;omni_python/__init__.py&#x27;
adding &#x27;omni_python/log.py&#x27;
adding &#x27;omni_python-0.1.0.dist-info/METADATA&#x27;
adding &#x27;omni_python-0.1.0.dist-info/WHEEL&#x27;
adding &#x27;omni_python-0.1.0.dist-info/top_level.txt&#x27;
adding &#x27;omni_python-0.1.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built omni_http-0.1.0.tar.gz and omni_http-0.1.0-py3-none-any.whl
Successfully built omni_python-0.1.0.tar.gz and omni_python-0.1.0-py3-none-any.whl
[ 51%] Built target py_omni_http
[ 51%] Built target py_omni_python
[ 51%] Linking C static library libpcre2-8.a
[ 51%] Built target pcre2-8-static
[ 51%] Linking CXX executable inja
[ 51%] Built target inja
make: *** [Makefile:146: all] Error 2</pre>

postgresql19Packages.pg_bigm
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/c9mv5v53f7vy3wd00ah0f77k509mzmn7-bash-5.3p15/bin/bash USE_PGXS=1
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wmissing-format-attribute -Wimplicit-fallthrough -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -Wstrict-prototypes -Wold-style-definition -fPIC -fvisibility=hidden -I. -I./ -I/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server -I/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/internal -D_GNU_SOURCE  -I/nix/store/3hl26bndb4a2kim274ahqs7zysrqlfya-libxml2-2.15.3-dev/include/libxml2 -I/nix/store/67znwxvafjp7xlrxrq7f381wgrn8gbry-lz4-1.10.0-dev/include -I/nix/store/vm13cagj8s0704qqj4crvca3hsm86jah-zstd-1.5.7-dev/include -I/nix/store/dmqm0zfnjgr80knam6pcdlq2cka02xv8-icu4c-78.3-dev/include -I/nix/store/sniwgcq510lfqhjd2b2qccrf3a82nnjy-numactl-2.0.18-dev/include -I/nix/store/bdxp172lkklmkyz1jzvpbhcvya8ysnna-liburing-2.14-dev/include  -c -o bigm_op.o bigm_op.c
bigm_op.c:177:19: error: use of undeclared identifier &#x27;database_ctype_is_c&#x27;
  177 |         if (clen == 1 || database_ctype_is_c)
      |                          ^~~~~~~~~~~~~~~~~~~
bigm_op.c:180:2: error: call to undeclared function &#x27;char2wchar&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  180 |         char2wchar(character, WC_BUF_LEN, ptr, clen, mylocale);
      |         ^
bigm_op.c:180:2: note: did you mean &#x27;wchar2char&#x27;?
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/utils/pg_locale.h:234:15: note: &#x27;wchar2char&#x27; declared here
  234 | extern size_t wchar2char(char *to, const wchar_t *from, size_t tolen,
      |               ^
2 errors generated.
make: *** [&lt;builtin&gt;: bigm_op.o] Error 1</pre>

postgresql19Packages.pg_cron
<pre>      |                     ^
In file included from src/job_metadata.c:36:
In file included from /nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/commands/trigger.h:18:
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/nodes/execnodes.h:54:28: error: redefinition of typedef &#x27;pairingheap&#x27; is a C11 feature [-Werror,-Wtypedef-redefinition]
   54 | typedef struct pairingheap pairingheap;
      |                            ^
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/lib/pairingheap.h:76:3: note: previous definition is here
   76 | } pairingheap;
      |   ^
In file included from src/job_metadata.c:36:
In file included from /nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/commands/trigger.h:18:
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/nodes/execnodes.h:56:33: error: redefinition of typedef &#x27;QueryEnvironment&#x27; is a C11 feature [-Werror,-Wtypedef-redefinition]
   56 | typedef struct QueryEnvironment QueryEnvironment;
      |                                 ^
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/utils/queryenvironment.h:64:33: note: previous definition is here
   64 | typedef struct QueryEnvironment QueryEnvironment;
      |                                 ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make: *** [&lt;builtin&gt;: src/job_metadata.o] Error 1</pre>

postgresql19Packages.pg_duckdb
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/kp2wdj875lc66gwi0ncn180nf1ml34r2-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/c9mv5v53f7vy3wd00ah0f77k509mzmn7-bash-5.3p15/bin/bash GEN=ninja DUCKDB_BUILD=ReleaseStatic PG_CONFIG=/nix/store/i0zndrpi738nlcfh527qzha4c5g6xx5z-pg_config/bin/pg_config DUCKDB_VERSION=v1.4.3-0-gd1dc88f950 EXTENSION_CONFIGS=/nix/store/7cyqvp3gcmf80isfgwfav1d8hpvsqhp4-pg_duckdb_httpfs.cmake\;../pg_duckdb_extensions.cmake
Makefile.global:12: *** Maximum supported version of PostgreSQL is 18 (but have 19).  Stop.</pre>

postgresql19Packages.pg_graphql
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/pg_graphql-1.6.1-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargo-pgrx buildPhase
error: unexpected argument &#x27;--pg19&#x27; found

  tip: a similar argument exists: &#x27;--pg18&#x27;

Usage: cargo pgrx init --pg18 &lt;PG18&gt;

For more information, try &#x27;--help&#x27;.</pre>

postgresql19Packages.pg_hll
<pre>/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/nodes/execnodes.h:241:3: note: previous definition is here
  241 | } IndexInfo;
      |   ^
In file included from src/hll.c:35:
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/access/genam.h:30:30: error: redefinition of typedef &#x27;Relation&#x27; is a C11 feature [-Werror,-Wtypedef-redefinition]
   30 | typedef struct RelationData *Relation;
      |                              ^
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/nodes/execnodes.h:57:30: note: previous definition is here
   57 | typedef struct RelationData *Relation;
      |                              ^
In file included from src/hll.c:35:
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/access/genam.h:31:26: error: redefinition of typedef &#x27;TIDBitmap&#x27; is a C11 feature [-Werror,-Wtypedef-redefinition]
   31 | typedef struct TIDBitmap TIDBitmap;
      |                          ^
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/nodes/execnodes.h:62:26: note: previous definition is here
   62 | typedef struct TIDBitmap TIDBitmap;
      |                          ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make: *** [&lt;builtin&gt;: src/hll.o] Error 1</pre>

postgresql19Packages.pg_ivm
<pre>   31 |                                                                  Oid indexRelationId,
      |                                                                  ~~~~~~~~~~~~~~~~~~~~
   32 |                                                                  Oid parentIndexId,
      |                                                                  ~~~~~~~~~~~~~~~~~~
   33 |                                                                  Oid parentConstraintId,
      |                                                                  ~~~~~~~~~~~~~~~~~~~~~~~
   34 |                                                                  int total_parts,
      |                                                                  ~~~~~~~~~~~~~~~~
   35 |                                                                  bool is_alter_table,
      |                                                                  ~~~~~~~~~~~~~~~~~~~~
   36 |                                                                  bool check_rights,
      |                                                                  ~~~~~~~~~~~~~~~~~~
   37 |                                                                  bool check_not_in_use,
      |                                                                  ~~~~~~~~~~~~~~~~~~~~~~
   38 |                                                                  bool skip_build,
      |                                                                  ~~~~~~~~~~~~~~~~
   39 |                                                                  bool quiet);
      |                                                                  ~~~~~~~~~~
1 error generated.
make: *** [&lt;builtin&gt;: createas.o] Error 1</pre>

postgresql19Packages.pg_search
<pre>Validating consistency between /build/source/Cargo.lock and /build/pg_search-0.24.3-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Copying Chinese dictionary to Lindera cache
Copying Japanese dictionary to Lindera cache
Copying Korean dictionary to Lindera cache
Lindera cache prepared at /build/lindera-cache
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargo-pgrx buildPhase
error: unexpected argument &#x27;--pg19&#x27; found

  tip: a similar argument exists: &#x27;--pg18&#x27;

Usage: cargo pgrx init --pg18 &lt;PG18&gt;

For more information, try &#x27;--help&#x27;.</pre>

postgresql19Packages.pg_similarity
<pre>hamming.c:47:10: error: use of undeclared identifier &#x27;pa&#x27;
   47 |         bits8           *pa, *pb;
      |                          ^~
hamming.c:47:15: error: use of undeclared identifier &#x27;pb&#x27;
   47 |         bits8           *pa, *pb;
      |                               ^~
hamming.c:69:2: error: use of undeclared identifier &#x27;pa&#x27;
   69 |         pa = VARBITS(a);
      |         ^~
hamming.c:70:2: error: use of undeclared identifier &#x27;pb&#x27;
   70 |         pb = VARBITS(b);
      |         ^~
hamming.c:74:8: error: use of undeclared identifier &#x27;pa&#x27;
   74 |                 n = *pa++ ^ *pb++;
      |                      ^~
hamming.c:74:16: error: use of undeclared identifier &#x27;pb&#x27;
   74 |                 n = *pa++ ^ *pb++;
      |                              ^~
7 errors generated.
make: *** [&lt;builtin&gt;: hamming.o] Error 1</pre>

postgresql19Packages.pg_textsearch
<pre> 1054 | slist_next_node(slist_head *head, slist_node *node)
      |                             ^
In file included from src/access/build_parallel.c:21:
In file included from /nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/access/tableam.h:24:
In file included from /nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/storage/read_stream.h:17:
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/storage/bufmgr.h:457:26: warning: unused parameter &#x27;buffer&#x27; [-Wunused-parameter]
  457 | BufferGetPageSize(Buffer buffer)
      |                          ^
src/access/build_parallel.c:251:66: error: too few arguments to function call, expected 5, have 4
  251 |                         scan = table_beginscan_tidrange(heap, snap, &amp;min_tid, &amp;max_tid);
      |                                ~~~~~~~~~~~~~~~~~~~~~~~~                               ^
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/access/tableam.h:1119:1: note: &#x27;table_beginscan_tidrange&#x27; declared here
 1119 | table_beginscan_tidrange(Relation rel, Snapshot snapshot,
      | ^                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 1120 |                                                  ItemPointer mintid,
      |                                                  ~~~~~~~~~~~~~~~~~~~
 1121 |                                                  ItemPointer maxtid, uint32 flags)
      |                                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
5 warnings and 1 error generated.
make: *** [&lt;builtin&gt;: src/access/build_parallel.o] Error 1</pre>

postgresql19Packages.pg_tle
<pre>./include/compatibility.h:387:127: note: expanded from macro &#x27;FUNCNAME_GET_CANDIDATES&#x27;
  387 |         FuncnameGetCandidates(names, nargs, argnames, expand_variadic, expand_defaults, false /* include_out_arguments */, missing_ok)
      |         ~~~~~~~~~~~~~~~~~~~~~                                                                                                        ^
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/catalog/namespace.h:118:26: note: &#x27;FuncnameGetCandidates&#x27; declared here
  118 | extern FuncCandidateList FuncnameGetCandidates(List *names,
      |                          ^                     ~~~~~~~~~~~~
  119 |                                                                                            int nargs, List *argnames,
      |                                                                                            ~~~~~~~~~~~~~~~~~~~~~~~~~~
  120 |                                                                                            bool expand_variadic,
      |                                                                                            ~~~~~~~~~~~~~~~~~~~~~
  121 |                                                                                            bool expand_defaults,
      |                                                                                            ~~~~~~~~~~~~~~~~~~~~~
  122 |                                                                                            bool include_out_arguments,
      |                                                                                            ~~~~~~~~~~~~~~~~~~~~~~~~~~~
  123 |                                                                                            bool missing_ok,
      |                                                                                            ~~~~~~~~~~~~~~~~
  124 |                                                                                            int *fgc_flags);
      |                                                                                            ~~~~~~~~~~~~~~
6 warnings and 5 errors generated.
make: *** [&lt;builtin&gt;: src/tleextension.o] Error 1</pre>

postgresql19Packages.pg_topn
<pre>topn.c:1154:34: warning: incompatible pointer types passing &#x27;JsonbParseState **&#x27; (aka &#x27;struct JsonbParseState **&#x27;) to parameter of type &#x27;JsonbInState *&#x27; (aka &#x27;struct JsonbInState *&#x27;) [-Wincompatible-pointer-types]
 1154 |                                 _state-&gt;res = pushJsonbValue(&amp;_state-&gt;parseState, WJB_ELEM, &amp;v);
      |                                                              ^~~~~~~~~~~~~~~~~~~
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/utils/jsonb.h:434:42: note: passing argument to parameter &#x27;pstate&#x27; here
  434 | extern void pushJsonbValue(JsonbInState *pstate,
      |                                          ^
topn.c:1157:13: error: no member named &#x27;res&#x27; in &#x27;struct JsonbInState&#x27;
 1157 |                                 _state-&gt;res = pushJsonbValue(&amp;_state-&gt;parseState, WJB_VALUE, &amp;v);
      |                                 ~~~~~~  ^
topn.c:1157:34: warning: incompatible pointer types passing &#x27;JsonbParseState **&#x27; (aka &#x27;struct JsonbParseState **&#x27;) to parameter of type &#x27;JsonbInState *&#x27; (aka &#x27;struct JsonbInState *&#x27;) [-Wincompatible-pointer-types]
 1157 |                                 _state-&gt;res = pushJsonbValue(&amp;_state-&gt;parseState, WJB_VALUE, &amp;v);
      |                                                              ^~~~~~~~~~~~~~~~~~~
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/utils/jsonb.h:434:42: note: passing argument to parameter &#x27;pstate&#x27; here
  434 | extern void pushJsonbValue(JsonbInState *pstate,
      |                                          ^
topn.c:1198:33: error: no member named &#x27;res&#x27; in &#x27;struct JsonbInState&#x27;
 1198 |         return JsonbValueToJsonb(state.res);
      |                                  ~~~~~ ^
10 warnings and 13 errors generated.
make: *** [&lt;builtin&gt;: topn.o] Error 1</pre>

postgresql19Packages.pgroonga
<pre>  130 |                                                    nKeys,
  131 |                                                    nOrderBys);
      |                                                             ^
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/access/genam.h:157:22: note: &#x27;index_beginscan&#x27; declared here
  157 | extern IndexScanDesc index_beginscan(Relation heapRelation,
      |                      ^               ~~~~~~~~~~~~~~~~~~~~~~
  158 |                                                                          Relation indexRelation,
      |                                                                          ~~~~~~~~~~~~~~~~~~~~~~~
  159 |                                                                          Snapshot snapshot,
      |                                                                          ~~~~~~~~~~~~~~~~~~
  160 |                                                                          IndexScanInstrumentation *instrument,
      |                                                                          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  161 |                                                                          int nkeys, int norderbys,
      |                                                                          ~~~~~~~~~~~~~~~~~~~~~~~~~
  162 |                                                                          uint32 flags);
      |                                                                          ~~~~~~~~~~~~
1 error generated.
make[1]: *** [&lt;builtin&gt;: src/pgrn-alias.o] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:2: all] Error 2</pre>

postgresql19Packages.pgvectorscale
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/120q1r7wbvim26bwf60ddr9c0vwabm3q-add-Cargo.lock.patch
patching file Cargo.lock
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/pgvectorscale-0.9.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargo-pgrx buildPhase
error: unexpected argument &#x27;--pg19&#x27; found

  tip: a similar argument exists: &#x27;--pg18&#x27;

Usage: cargo pgrx init --pg18 &lt;PG18&gt;

For more information, try &#x27;--help&#x27;.</pre>

postgresql19Packages.pgx_ulid
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/pgx_ulid-0.2.3-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargo-pgrx buildPhase
error: unexpected argument &#x27;--pg19&#x27; found

  tip: a similar argument exists: &#x27;--pg18&#x27;

Usage: cargo pgrx init --pg18 &lt;PG18&gt;

For more information, try &#x27;--help&#x27;.</pre>

postgresql19Packages.pointcloud
<pre>      |   ^~~~~~
pc_access.c:249:3: error: use of undeclared identifier &#x27;bitmap&#x27;
  249 |   bitmap = ARR_NULLBITMAP(array);
      |   ^~~~~~
pc_access.c:253:27: error: use of undeclared identifier &#x27;bitmap&#x27;
  253 |     if (!array_get_isnull(bitmap, i))
      |                           ^~~~~~
pc_access.c:1130:3: error: use of undeclared identifier &#x27;bits8&#x27;
 1130 |   bits8 *bitmap = ARR_NULLBITMAP(array);
      |   ^~~~~
pc_access.c:1130:10: error: use of undeclared identifier &#x27;bitmap&#x27;
 1130 |   bits8 *bitmap = ARR_NULLBITMAP(array);
      |          ^~~~~~
pc_access.c:1134:26: error: use of undeclared identifier &#x27;bitmap&#x27;
 1134 |     if (array_get_isnull(bitmap, i))
      |                          ^~~~~~
14 errors generated.
make[1]: *** [&lt;builtin&gt;: pc_access.o] Error 1
make[1]: Leaving directory &#x27;/build/source/pgsql&#x27;
make: *** [Makefile:4: all] Error 2</pre>

postgresql19Packages.repmgr
<pre>      |                               ^
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/executor/tuptable.h:144:3: note: previous definition is here
  144 | } TupleTableSlot;
      |   ^
In file included from repmgr.c:43:
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/pgstat.h:25:34: warning: redefinition of typedef &#x27;FullTransactionId&#x27; is a C11 feature [-Wtypedef-redefinition]
   25 | typedef struct FullTransactionId FullTransactionId;
      |                                  ^
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/access/transam.h:68:3: note: previous definition is here
   68 | } FullTransactionId;
      |   ^
In file included from repmgr.c:43:
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/pgstat.h:28:30: warning: redefinition of typedef &#x27;Relation&#x27; is a C11 feature [-Wtypedef-redefinition]
   28 | typedef struct RelationData *Relation;
      |                              ^
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/utils/relcache.h:27:30: note: previous definition is here
   27 | typedef struct RelationData *Relation;
      |                              ^
11 warnings and 12 errors generated.
make: *** [&lt;builtin&gt;: repmgr.o] Error 1</pre>

postgresql19Packages.rum
<pre>src/rum.h:1077:19: warning: arithmetic on a pointer to void is a GNU extension [-Wgnu-pointer-arith]
 1077 |                 ptr = (Pointer) att_addlength_pointer(ptr, attr-&gt;attlen, ptr);
      |                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/access/tupmacs.h:444:16: note: expanded from macro &#x27;att_addlength_pointer&#x27;
  444 |                 (cur_offset) + (strlen((const char *) (attptr)) + 1) \
      |                 ~~~~~~~~~~~~ ^
src/rumsort.c:503:26: error: incomplete definition of type &#x27;MinimalTupleData&#x27; (aka &#x27;struct MinimalTupleData&#x27;)
  503 |                 tuplen = MAXALIGN(tuple-&gt;t_len);
      |                                   ~~~~~^
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/access/htup.h:25:16: note: forward declaration of &#x27;struct MinimalTupleData&#x27;
   25 | typedef struct MinimalTupleData MinimalTupleData;
      |                ^
src/rumsort.c:533:26: error: incomplete definition of type &#x27;MinimalTupleData&#x27; (aka &#x27;struct MinimalTupleData&#x27;)
  533 |                 tuplen = MAXALIGN(tuple-&gt;t_len);
      |                                   ~~~~~^
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/access/htup.h:25:16: note: forward declaration of &#x27;struct MinimalTupleData&#x27;
   25 | typedef struct MinimalTupleData MinimalTupleData;
      |                ^
9 warnings and 4 errors generated.
make: *** [&lt;builtin&gt;: src/rumsort.o] Error 1</pre>

postgresql19Packages.tds_fdw
<pre>build flags: SHELL=/nix/store/c9mv5v53f7vy3wd00ah0f77k509mzmn7-bash-5.3p15/bin/bash
clang -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wmissing-format-attribute -Wimplicit-fallthrough -Wcast-function-type -Wformat-security -Wmissing-variable-declarations -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-unused-command-line-argument -Wno-compound-token-split-by-macro -Wno-format-truncation -Wno-cast-function-type-strict -g -fdata-sections -ffunction-sections -flto -Wstrict-prototypes -Wold-style-definition -fPIC -fvisibility=hidden -I./include/ -fvisibility=hidden  -I. -I./ -I/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server -I/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/internal -D_GNU_SOURCE  -I/nix/store/3hl26bndb4a2kim274ahqs7zysrqlfya-libxml2-2.15.3-dev/include/libxml2 -I/nix/store/67znwxvafjp7xlrxrq7f381wgrn8gbry-lz4-1.10.0-dev/include -I/nix/store/vm13cagj8s0704qqj4crvca3hsm86jah-zstd-1.5.7-dev/include -I/nix/store/dmqm0zfnjgr80knam6pcdlq2cka02xv8-icu4c-78.3-dev/include -I/nix/store/sniwgcq510lfqhjd2b2qccrf3a82nnjy-numactl-2.0.18-dev/include -I/nix/store/bdxp172lkklmkyz1jzvpbhcvya8ysnna-liburing-2.14-dev/include  -c -o src/tds_fdw.o src/tds_fdw.c
src/tds_fdw.c:187:22: error: incompatible function pointer types passing &#x27;void (int)&#x27; to parameter of type &#x27;pqsigfunc&#x27; (aka &#x27;void (*)(int, const struct pg_signal_info *)&#x27;) [-Wincompatible-function-pointer-types]
  187 |     pqsignal(SIGINT, tds_signal_handler);
      |                      ^~~~~~~~~~~~~~~~~~
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/port.h:554:43: note: passing argument to parameter &#x27;func&#x27; here
  554 | extern void pqsignal(int signo, pqsigfunc func);
      |                                           ^
src/tds_fdw.c:3994:8: warning: unused variable &#x27;is_sql_server&#x27; [-Wunused-variable]
 3994 |         bool            is_sql_server = true;
      |                         ^~~~~~~~~~~~~
src/tds_fdw.c:3995:17: warning: unused variable &#x27;buf&#x27; [-Wunused-variable]
 3995 |         StringInfoData buf;
      |                        ^~~
src/tds_fdw.c:4190:23: warning: a function declaration without a prototype is deprecated in all versions of C [-Wstrict-prototypes]
 4190 | void tds_clear_signals()
      |                       ^
      |                        void
3 warnings and 1 error generated.
make: *** [&lt;builtin&gt;: src/tds_fdw.o] Error 1</pre>

postgresql19Packages.temporal_tables
<pre>versioning.c:1097:13: error: use of undeclared identifier &#x27;ctl&#x27;
 1097 |                                                                    &amp;ctl,
      |                                                                     ^~~
versioning.c:1101:12: error: use of undeclared identifier &#x27;HASH_ALLOC&#x27;
 1101 |                                                                    HASH_ALLOC | HASH_ELEM | HASH_BLOBS
      |                                                                    ^~~~~~~~~~
versioning.c:1101:25: error: use of undeclared identifier &#x27;HASH_ELEM&#x27;
 1101 |                                                                    HASH_ALLOC | HASH_ELEM | HASH_BLOBS
      |                                                                                 ^~~~~~~~~
versioning.c:1101:37: error: use of undeclared identifier &#x27;HASH_BLOBS&#x27;
 1101 |                                                                    HASH_ALLOC | HASH_ELEM | HASH_BLOBS
      |                                                                                             ^~~~~~~~~~
versioning.c:1120:34: error: call to undeclared function &#x27;hash_search&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 1120 |         entry = (VersioningHashEntry *) hash_search(versioning_cache,
      |                                         ^
versioning.c:1122:13: error: use of undeclared identifier &#x27;HASH_ENTER&#x27;
 1122 |                                                                                                 HASH_ENTER,
      |                                                                                                 ^~~~~~~~~~
6 warnings and 13 errors generated.
make: *** [&lt;builtin&gt;: versioning.o] Error 1</pre>

postgresql19Packages.wal2json
<pre>/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/varatt.h:361:39: note: passing argument to parameter &#x27;PTR&#x27; here
  361 | VARATT_IS_EXTERNAL_ONDISK(const void *PTR)
      |                                       ^
wal2json.c:2141:68: error: incompatible integer to pointer conversion passing &#x27;Datum&#x27; (aka &#x27;unsigned long&#x27;) to parameter of type &#x27;const void *&#x27; [-Wint-conversion]
 2141 |                 if (!nulls[i] &amp;&amp; attr-&gt;attlen == -1 &amp;&amp; VARATT_IS_EXTERNAL_ONDISK(values[i]))
      |                                                                                  ^~~~~~~~~
/nix/store/5sjcjrbdglx16p808d8cl58i44rfrrvk-postgresql-19beta2-dev/include/server/varatt.h:361:39: note: passing argument to parameter &#x27;PTR&#x27; here
  361 | VARATT_IS_EXTERNAL_ONDISK(const void *PTR)
      |                                       ^
wal2json.c:2381:79: error: no member named &#x27;xact_time&#x27; in &#x27;struct ReorderBufferTXN&#x27;
 2381 |                 appendStringInfo(ctx-&gt;out, &quot;,\&quot;timestamp\&quot;:\&quot;%s\&quot;&quot;, timestamptz_to_str(txn-&gt;xact_time.commit_time));
      |                                                                                        ~~~  ^
wal2json.c:2736:80: error: no member named &#x27;xact_time&#x27; in &#x27;struct ReorderBufferTXN&#x27;
 2736 |                         appendStringInfo(ctx-&gt;out, &quot;,\&quot;timestamp\&quot;:\&quot;%s\&quot;&quot;, timestamptz_to_str(txn-&gt;xact_time.commit_time));
      |                                                                                                ~~~  ^
wal2json.c:2965:80: error: no member named &#x27;xact_time&#x27; in &#x27;struct ReorderBufferTXN&#x27;
 2965 |                         appendStringInfo(ctx-&gt;out, &quot;,\&quot;timestamp\&quot;:\&quot;%s\&quot;&quot;, timestamptz_to_str(txn-&gt;xact_time.commit_time));
      |                                                                                                ~~~  ^
16 errors generated.
make: *** [&lt;builtin&gt;: wal2json.o] Error 1</pre>

---
WARNING: Some logs were not included in this report: there were too many.
