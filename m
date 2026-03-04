From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixPackageSets.git: 2.95.0-pre-20260103_d387c9113c73 -> 2.95.0-pre-20260131_64d610fddca5
Date: Wed, 04 Mar 2026 16:58:42 +0000
Message-ID: <480992.c3998849012@nixpkgs.nixlore.dev>
In-Reply-To: <480992@nixpkgs.nixlore.dev>
References: <480992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480992#issuecomment-3998849012
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480992`
Commit: `340121902cc4ce0208dbe8ca2ddb131082810ca7`

---
### `x86_64-linux`

  :x: 18 packages failed to build:

- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.debug
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nixpkgs-reviewFull.dist

  :white_check_mark: 36 packages built:

- lix (lixPackageSets.latest.lix, lixPackageSets.lix_2_94.lix, lixPackageSets.stable.lix)
- lix.debug (lixPackageSets.latest.lix.debug, lixPackageSets.lix_2_94.lix.debug, lixPackageSets.stable.lix.debug)
- lix.dev (lixPackageSets.latest.lix.dev, lixPackageSets.lix_2_94.lix.dev, lixPackageSets.stable.lix.dev)
- lix.devdoc (lixPackageSets.latest.lix.devdoc, lixPackageSets.lix_2_94.lix.devdoc, lixPackageSets.stable.lix.devdoc)
- lix.doc (lixPackageSets.latest.lix.doc, lixPackageSets.lix_2_94.lix.doc, lixPackageSets.stable.lix.doc)
- lix.man (lixPackageSets.latest.lix.man, lixPackageSets.lix_2_94.lix.man, lixPackageSets.stable.lix.man)
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_94.colmena, lixPackageSets.stable.colmena)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_94.nix-direnv, lixPackageSets.stable.nix-direnv)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_94.nix-eval-jobs, lixPackageSets.stable.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_94.nix-fast-build, lixPackageSets.stable.nix-fast-build)
- lixPackageSets.latest.nix-fast-build.dist (lixPackageSets.lix_2_94.nix-fast-build.dist, lixPackageSets.stable.nix-fast-build.dist)
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_94.nix-init, lixPackageSets.stable.nix-init)
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist, lixPackageSets.stable.nix-update.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review, lixPackageSets.stable.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist, lixPackageSets.stable.nixpkgs-review.dist)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_94.nixpkgs-reviewFull, lixPackageSets.stable.nixpkgs-reviewFull)
- lixPackageSets.latest.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_94.nixpkgs-reviewFull.dist, lixPackageSets.stable.nixpkgs-reviewFull.dist)
- lixPackageSets.lix_2_93.colmena
- lixPackageSets.lix_2_93.lix
- lixPackageSets.lix_2_93.lix.debug
- lixPackageSets.lix_2_93.lix.dev
- lixPackageSets.lix_2_93.lix.devdoc
- lixPackageSets.lix_2_93.lix.doc
- lixPackageSets.lix_2_93.lix.man
- lixPackageSets.lix_2_93.nix-direnv
- lixPackageSets.lix_2_93.nix-eval-jobs
- lixPackageSets.lix_2_93.nix-fast-build
- lixPackageSets.lix_2_93.nix-fast-build.dist
- lixPackageSets.lix_2_93.nix-init
- lixPackageSets.lix_2_93.nix-update
- lixPackageSets.lix_2_93.nix-update.dist
- lixPackageSets.lix_2_93.nixpkgs-review
- lixPackageSets.lix_2_93.nixpkgs-review.dist
- lixPackageSets.lix_2_93.nixpkgs-reviewFull
- lixPackageSets.lix_2_93.nixpkgs-reviewFull.dist

---

Error logs: `x86_64-linux`

lixPackageSets.git.lix
<pre>error=switch -Werror=switch-enum -Werror=unused-result -Wdeprecated-copy -Wignored-qualifiers -Werror=suggest-override -Werror=embedded-directive -DJSON_DISABLE_ENUM_SERIALIZATION=1 -fsanitize=signed-integer-overflow -fsanitize-undefined-trap-on-error -ffile-prefix-map=../lix=lix -DGTEST_HAS_PTHREAD=1 -D_DEFAULT_SOURCE -D_XOPEN_SOURCE=600 -pthread -isystem/nix/store/9gr0djghzfm0l9k66c0wyi556d1jrhlk-libcpuid-0.8.1-dev/include/libcpuid -DBOOST_ALL_NO_LIB -MD -MQ tests/unit/liblixexpr-tests.p/libexpr_json.cc.o -MF tests/unit/liblixexpr-tests.p/libexpr_json.cc.o.d -o tests/unit/liblixexpr-tests.p/libexpr_json.cc.o -c ../tests/unit/libexpr/json.cc
[375/536] clang++ -Itests/unit/liblixexpr-tests.p -Itests/unit -I../tests/unit -I../tests/unit/libexpr-support -I../tests/unit/libstore-support -I. -I.. -Ilix -flto -fdiagnostics-color=always -fpch-instantiate-templates -include-pch tests/unit/liblixexpr-tests.p/precompiled-headers.hh.pch -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=c++23 -O2 -g -DLIX_UR_COMPILER_UWU -fpch-instantiate-templates -DLOWDOWN_SEPARATE_TERM_OPTS -include lix/config.h -Wno-unused-parameter -Wno-deprecated-declarations -Wno-missing-field-initializers -Wimplicit-fallthrough -Werror=switch -Werror=switch-enum -Werror=unused-result -Wdeprecated-copy -Wignored-qualifiers -Werror=suggest-override -Werror=embedded-directive -DJSON_DISABLE_ENUM_SERIALIZATION=1 -fsanitize=signed-integer-overflow -fsanitize-undefined-trap-on-error -ffile-prefix-map=../lix=lix -DGTEST_HAS_PTHREAD=1 -D_DEFAULT_SOURCE -D_XOPEN_SOURCE=600 -pthread -isystem/nix/store/9gr0djghzfm0l9k66c0wyi556d1jrhlk-libcpuid-0.8.1-dev/include/libcpuid -DBOOST_ALL_NO_LIB -MD -MQ tests/unit/liblixexpr-tests.p/libexpr_attr-path.cc.o -MF tests/unit/liblixexpr-tests.p/libexpr_attr-path.cc.o.d -o tests/unit/liblixexpr-tests.p/libexpr_attr-path.cc.o -c ../tests/unit/libexpr/attr-path.cc
[376/536] clang++ -Itests/unit/liblix-tests.p -Itests/unit -I../tests/unit -I. -I.. -Ilix -flto -fdiagnostics-color=always -fpch-instantiate-templates -include-pch tests/unit/liblix-tests.p/precompiled-headers.hh.pch -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=c++23 -O2 -g -DLIX_UR_COMPILER_UWU -fpch-instantiate-templates -DLOWDOWN_SEPARATE_TERM_OPTS -include lix/config.h -Wno-unused-parameter -Wno-deprecated-declarations -Wno-missing-field-initializers -Wimplicit-fallthrough -Werror=switch -Werror=switch-enum -Werror=unused-result -Wdeprecated-copy -Wignored-qualifiers -Werror=suggest-override -Werror=embedded-directive -DJSON_DISABLE_ENUM_SERIALIZATION=1 -fsanitize=signed-integer-overflow -fsanitize-undefined-trap-on-error -ffile-prefix-map=../lix=lix -DGTEST_HAS_PTHREAD=1 -D_DEFAULT_SOURCE -D_XOPEN_SOURCE=600 -pthread -isystem/nix/store/9gr0djghzfm0l9k66c0wyi556d1jrhlk-libcpuid-0.8.1-dev/include/libcpuid -DBOOST_ALL_NO_LIB -MD -MQ tests/unit/liblix-tests.p/libcmd_args.cc.o -MF tests/unit/liblix-tests.p/libcmd_args.cc.o.d -o tests/unit/liblix-tests.p/libcmd_args.cc.o -c ../tests/unit/libcmd/args.cc
[377/536] clang++ -Itests/unit/liblixexpr-tests.p -Itests/unit -I../tests/unit -I../tests/unit/libexpr-support -I../tests/unit/libstore-support -I. -I.. -Ilix -flto -fdiagnostics-color=always -fpch-instantiate-templates -include-pch tests/unit/liblixexpr-tests.p/precompiled-headers.hh.pch -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=c++23 -O2 -g -DLIX_UR_COMPILER_UWU -fpch-instantiate-templates -DLOWDOWN_SEPARATE_TERM_OPTS -include lix/config.h -Wno-unused-parameter -Wno-deprecated-declarations -Wno-missing-field-initializers -Wimplicit-fallthrough -Werror=switch -Werror=switch-enum -Werror=unused-result -Wdeprecated-copy -Wignored-qualifiers -Werror=suggest-override -Werror=embedded-directive -DJSON_DISABLE_ENUM_SERIALIZATION=1 -fsanitize=signed-integer-overflow -fsanitize-undefined-trap-on-error -ffile-prefix-map=../lix=lix -DGTEST_HAS_PTHREAD=1 -D_DEFAULT_SOURCE -D_XOPEN_SOURCE=600 -pthread -isystem/nix/store/9gr0djghzfm0l9k66c0wyi556d1jrhlk-libcpuid-0.8.1-dev/include/libcpuid -DBOOST_ALL_NO_LIB -MD -MQ tests/unit/liblixexpr-tests.p/libexpr_trivial.cc.o -MF tests/unit/liblixexpr-tests.p/libexpr_trivial.cc.o.d -o tests/unit/liblixexpr-tests.p/libexpr_trivial.cc.o -c ../tests/unit/libexpr/trivial.cc
[378/536] clang++ -Itests/unit/liblixmain-tests.p -Itests/unit -I../tests/unit -I. -I.. -Ilix -flto -fdiagnostics-color=always -fpch-instantiate-templates -include-pch tests/unit/liblixmain-tests.p/precompiled-headers.hh.pch -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=c++23 -O2 -g -DLIX_UR_COMPILER_UWU -fpch-instantiate-templates -DLOWDOWN_SEPARATE_TERM_OPTS -include lix/config.h -Wno-unused-parameter -Wno-deprecated-declarations -Wno-missing-field-initializers -Wimplicit-fallthrough -Werror=switch -Werror=switch-enum -Werror=unused-result -Wdeprecated-copy -Wignored-qualifiers -Werror=suggest-override -Werror=embedded-directive -DJSON_DISABLE_ENUM_SERIALIZATION=1 -fsanitize=signed-integer-overflow -fsanitize-undefined-trap-on-error -ffile-prefix-map=../lix=lix -DGTEST_HAS_PTHREAD=1 -D_DEFAULT_SOURCE -D_XOPEN_SOURCE=600 -pthread -isystem/nix/store/9gr0djghzfm0l9k66c0wyi556d1jrhlk-libcpuid-0.8.1-dev/include/libcpuid -DBOOST_ALL_NO_LIB -MD -MQ tests/unit/liblixmain-tests.p/libmain_progress-bar.cc.o -MF tests/unit/liblixmain-tests.p/libmain_progress-bar.cc.o.d -o tests/unit/liblixmain-tests.p/libmain_progress-bar.cc.o -c ../tests/unit/libmain/progress-bar.cc
[379/536] clang++ -Itests/unit/liblixexpr-tests.p -Itests/unit -I../tests/unit -I../tests/unit/libexpr-support -I../tests/unit/libstore-support -I. -I.. -Ilix -flto -fdiagnostics-color=always -fpch-instantiate-templates -include-pch tests/unit/liblixexpr-tests.p/precompiled-headers.hh.pch -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=c++23 -O2 -g -DLIX_UR_COMPILER_UWU -fpch-instantiate-templates -DLOWDOWN_SEPARATE_TERM_OPTS -include lix/config.h -Wno-unused-parameter -Wno-deprecated-declarations -Wno-missing-field-initializers -Wimplicit-fallthrough -Werror=switch -Werror=switch-enum -Werror=unused-result -Wdeprecated-copy -Wignored-qualifiers -Werror=suggest-override -Werror=embedded-directive -DJSON_DISABLE_ENUM_SERIALIZATION=1 -fsanitize=signed-integer-overflow -fsanitize-undefined-trap-on-error -ffile-prefix-map=../lix=lix -DGTEST_HAS_PTHREAD=1 -D_DEFAULT_SOURCE -D_XOPEN_SOURCE=600 -pthread -isystem/nix/store/9gr0djghzfm0l9k66c0wyi556d1jrhlk-libcpuid-0.8.1-dev/include/libcpuid -DBOOST_ALL_NO_LIB -MD -MQ tests/unit/liblixexpr-tests.p/libexpr_value_context.cc.o -MF tests/unit/liblixexpr-tests.p/libexpr_value_context.cc.o.d -o tests/unit/liblixexpr-tests.p/libexpr_value_context.cc.o -c ../tests/unit/libexpr/value/context.cc
[380/536] clang++ -Itests/unit/liblixexpr-tests.p -Itests/unit -I../tests/unit -I../tests/unit/libexpr-support -I../tests/unit/libstore-support -I. -I.. -Ilix -flto -fdiagnostics-color=always -fpch-instantiate-templates -include-pch tests/unit/liblixexpr-tests.p/precompiled-headers.hh.pch -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=c++23 -O2 -g -DLIX_UR_COMPILER_UWU -fpch-instantiate-templates -DLOWDOWN_SEPARATE_TERM_OPTS -include lix/config.h -Wno-unused-parameter -Wno-deprecated-declarations -Wno-missing-field-initializers -Wimplicit-fallthrough -Werror=switch -Werror=switch-enum -Werror=unused-result -Wdeprecated-copy -Wignored-qualifiers -Werror=suggest-override -Werror=embedded-directive -DJSON_DISABLE_ENUM_SERIALIZATION=1 -fsanitize=signed-integer-overflow -fsanitize-undefined-trap-on-error -ffile-prefix-map=../lix=lix -DGTEST_HAS_PTHREAD=1 -D_DEFAULT_SOURCE -D_XOPEN_SOURCE=600 -pthread -isystem/nix/store/9gr0djghzfm0l9k66c0wyi556d1jrhlk-libcpuid-0.8.1-dev/include/libcpuid -DBOOST_ALL_NO_LIB -MD -MQ tests/unit/liblixexpr-tests.p/libexpr_value_print.cc.o -MF tests/unit/liblixexpr-tests.p/libexpr_value_print.cc.o.d -o tests/unit/liblixexpr-tests.p/libexpr_value_print.cc.o -c ../tests/unit/libexpr/value/print.cc
[381/536] clang++ -Itests/unit/liblixexpr-tests.p -Itests/unit -I../tests/unit -I../tests/unit/libexpr-support -I../tests/unit/libstore-support -I. -I.. -Ilix -flto -fdiagnostics-color=always -fpch-instantiate-templates -include-pch tests/unit/liblixexpr-tests.p/precompiled-headers.hh.pch -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=c++23 -O2 -g -DLIX_UR_COMPILER_UWU -fpch-instantiate-templates -DLOWDOWN_SEPARATE_TERM_OPTS -include lix/config.h -Wno-unused-parameter -Wno-deprecated-declarations -Wno-missing-field-initializers -Wimplicit-fallthrough -Werror=switch -Werror=switch-enum -Werror=unused-result -Wdeprecated-copy -Wignored-qualifiers -Werror=suggest-override -Werror=embedded-directive -DJSON_DISABLE_ENUM_SERIALIZATION=1 -fsanitize=signed-integer-overflow -fsanitize-undefined-trap-on-error -ffile-prefix-map=../lix=lix -DGTEST_HAS_PTHREAD=1 -D_DEFAULT_SOURCE -D_XOPEN_SOURCE=600 -pthread -isystem/nix/store/9gr0djghzfm0l9k66c0wyi556d1jrhlk-libcpuid-0.8.1-dev/include/libcpuid -DBOOST_ALL_NO_LIB -MD -MQ tests/unit/liblixexpr-tests.p/libexpr_primops.cc.o -MF tests/unit/liblixexpr-tests.p/libexpr_primops.cc.o.d -o tests/unit/liblixexpr-tests.p/libexpr_primops.cc.o -c ../tests/unit/libexpr/primops.cc
[382/536] clang++ -Itests/unit/liblixexpr-tests.p -Itests/unit -I../tests/unit -I../tests/unit/libexpr-support -I../tests/unit/libstore-support -I. -I.. -Ilix -flto -fdiagnostics-color=always -fpch-instantiate-templates -include-pch tests/unit/liblixexpr-tests.p/precompiled-headers.hh.pch -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=c++23 -O2 -g -DLIX_UR_COMPILER_UWU -fpch-instantiate-templates -DLOWDOWN_SEPARATE_TERM_OPTS -include lix/config.h -Wno-unused-parameter -Wno-deprecated-declarations -Wno-missing-field-initializers -Wimplicit-fallthrough -Werror=switch -Werror=switch-enum -Werror=unused-result -Wdeprecated-copy -Wignored-qualifiers -Werror=suggest-override -Werror=embedded-directive -DJSON_DISABLE_ENUM_SERIALIZATION=1 -fsanitize=signed-integer-overflow -fsanitize-undefined-trap-on-error -ffile-prefix-map=../lix=lix -DGTEST_HAS_PTHREAD=1 -D_DEFAULT_SOURCE -D_XOPEN_SOURCE=600 -pthread -isystem/nix/store/9gr0djghzfm0l9k66c0wyi556d1jrhlk-libcpuid-0.8.1-dev/include/libcpuid -DBOOST_ALL_NO_LIB -MD -MQ tests/unit/liblixexpr-tests.p/libexpr_error_traces.cc.o -MF tests/unit/liblixexpr-tests.p/libexpr_error_traces.cc.o.d -o tests/unit/liblixexpr-tests.p/libexpr_error_traces.cc.o -c ../tests/unit/libexpr/error_traces.cc
[383/536] clang++  -o lix/liblix.so lix/liblix.so.p/trace-probes.o lix/liblix.so.p/meson-generated_.._libutil_logging.capnp.c++.o lix/liblix.so.p/meson-generated_.._libutil_types.capnp.c++.o lix/liblix.so.p/meson-generated_.._libstore_types.capnp.c++.o lix/liblix.so.p/meson-generated_.._libstore_build_hook-instance.capnp.c++.o lix/liblix.so.p/libutil_abstract-config.cc.o lix/liblix.so.p/libutil_archive.cc.o lix/liblix.so.p/libutil_args.cc.o lix/liblix.so.p/libutil_async-io.cc.o lix/liblix.so.p/libutil_c-calls.cc.o lix/liblix.so.p/libutil_canon-path.cc.o lix/liblix.so.p/libutil_cgroup.cc.o lix/liblix.so.p/libutil_compression.cc.o lix/liblix.so.p/libutil_compute-levels.cc.o lix/liblix.so.p/libutil_config.cc.o lix/liblix.so.p/libutil_current-process.cc.o lix/liblix.so.p/libutil_deprecated-features.cc.o lix/liblix.so.p/libutil_english.cc.o lix/liblix.so.p/libutil_environment-variables.cc.o lix/liblix.so.p/libutil_error-trace.cc.o lix/liblix.so.p/libutil_error.cc.o lix/liblix.so.p/libutil_escape-char.cc.o lix/liblix.so.p/libutil_escape-string.cc.o lix/liblix.so.p/libutil_experimental-features.cc.o lix/liblix.so.p/libutil_file-descriptor.cc.o lix/liblix.so.p/libutil_file-system.cc.o lix/liblix.so.p/libutil_fmt.cc.o lix/liblix.so.p/libutil_git.cc.o lix/liblix.so.p/libutil_hash.cc.o lix/liblix.so.p/libutil_hilite.cc.o lix/liblix.so.p/libutil_io-buffer.cc.o lix/liblix.so.p/libutil_json-utils.cc.o lix/liblix.so.p/libutil_log-format.cc.o lix/liblix.so.p/libutil_logging-rpc.cc.o lix/liblix.so.p/libutil_logging.cc.o lix/liblix.so.p/libutil_monitor-fd.cc.o lix/liblix.so.p/libutil_mount.cc.o lix/liblix.so.p/libutil_namespaces.cc.o lix/liblix.so.p/libutil_position.cc.o lix/liblix.so.p/libutil_print-elided.cc.o lix/liblix.so.p/libutil_processes.cc.o lix/liblix.so.p/libutil_references.cc.o lix/liblix.so.p/libutil_regex.cc.o lix/liblix.so.p/libutil_serialise-async.cc.o lix/liblix.so.p/libutil_serialise.cc.o lix/liblix.so.p/libutil_shlex.cc.o lix/liblix.so.p/libutil_signals.cc.o lix/liblix.so.p/libutil_source-path.cc.o lix/liblix.so.p/libutil_strings.cc.o lix/liblix.so.p/libutil_suggestions.cc.o lix/liblix.so.p/libutil_tarfile.cc.o lix/liblix.so.p/libutil_terminal.cc.o lix/liblix.so.p/libutil_thread-name.cc.o lix/liblix.so.p/libutil_thread-pool.cc.o lix/liblix.so.p/libutil_unix-domain-socket.cc.o lix/liblix.so.p/libutil_url-name.cc.o lix/liblix.so.p/libutil_url.cc.o lix/liblix.so.p/libutil_users.cc.o lix/liblix.so.p/libutil_xml-writer.cc.o lix/liblix.so.p/libstore_binary-cache-store.cc.o lix/liblix.so.p/libstore_build-result.cc.o lix/liblix.so.p/libstore_build_child.cc.o lix/liblix.so.p/libstore_build_derivation-goal.cc.o lix/liblix.so.p/libstore_build_entry-points.cc.o lix/liblix.so.p/libstore_build_goal.cc.o lix/liblix.so.p/libstore_build_hook-instance.cc.o lix/liblix.so.p/libstore_build_local-derivation-goal.cc.o lix/liblix.so.p/libstore_build_personality.cc.o lix/liblix.so.p/libstore_build_substitution-goal.cc.o lix/liblix.so.p/libstore_build_worker.cc.o lix/liblix.so.p/libstore_builtins_buildenv.cc.o lix/liblix.so.p/libstore_builtins_fetchurl.cc.o lix/liblix.so.p/libstore_builtins_unpack-channel.cc.o lix/liblix.so.p/libstore_common-protocol.cc.o lix/liblix.so.p/libstore_content-address.cc.o lix/liblix.so.p/libstore_crypto.cc.o lix/liblix.so.p/libstore_daemon.cc.o lix/liblix.so.p/libstore_derivations.cc.o lix/liblix.so.p/libstore_derived-path.cc.o lix/liblix.so.p/libstore_dummy-store.cc.o lix/liblix.so.p/libstore_export-import.cc.o lix/liblix.so.p/libstore_filetransfer.cc.o lix/liblix.so.p/libstore_gc.cc.o lix/liblix.so.p/libstore_globals.cc.o lix/liblix.so.p/libstore_http-binary-cache-store.cc.o lix/liblix.so.p/libstore_legacy-ssh-store.cc.o lix/liblix.so.p/libstore_local-binary-cache-store.cc.o lix/liblix.so.p/libstore_local-fs-store.cc.o lix/liblix.so.p/libstore_local-store.cc.o lix/liblix.so.p/libstore_lock.cc.o lix/liblix.so.p/libstore_log-store.cc.o lix/liblix.so.p/libstore_machines.cc.o lix/liblix.so.p/libstore_make-content-addressed.cc.o lix/liblix.so.p/libstore_misc.cc.o lix/liblix.so.p/libstore_names.cc.o lix/liblix.so.p/libstore_nar-accessor.cc.o lix/liblix.so.p/libstore_nar-info-disk-cache.cc.o lix/liblix.so.p/libstore_nar-info.cc.o lix/liblix.so.p/libstore_optimise-store.cc.o lix/liblix.so.p/libstore_outputs-spec.cc.o lix/liblix.so.p/libstore_parsed-derivations.cc.o lix/liblix.so.p/libstore_path-info.cc.o lix/liblix.so.p/libstore_path-references.cc.o lix/liblix.so.p/libstore_path-tree.cc.o lix/liblix.so.p/libstore_path-with-outputs.cc.o lix/liblix.so.p/libstore_path.cc.o lix/liblix.so.p/libstore_pathlocks.cc.o lix/liblix.so.p/libstore_platform.cc.o lix/liblix.so.p/libstore_profiles.cc.o lix/liblix.so.p/libstore_realisation.cc.o lix/liblix.so.p/libstore_remote-fs-accessor.cc.o lix/liblix.so.p/libstore_remote-store.cc.o lix/liblix.so.p/libstore_s3-binary-cache-store.cc.o lix/liblix.so.p/libstore_serve-protocol.cc.o lix/liblix.so.p/libstore_sqlite.cc.o lix/liblix.so.p/libstore_ssh-store.cc.o lix/liblix.so.p/libstore_ssh.cc.o lix/liblix.so.p/libstore_store-api.cc.o lix/liblix.so.p/libstore_temporary-dir.cc.o lix/liblix.so.p/libstore_uds-remote-store.cc.o lix/liblix.so.p/libstore_worker-protocol.cc.o lix/liblix.so.p/libstore_platform_linux.cc.o lix/liblix.so.p/libfetchers_attrs.cc.o lix/liblix.so.p/libfetchers_cache.cc.o lix/liblix.so.p/libfetchers_fetch-settings.cc.o lix/liblix.so.p/libfetchers_fetch-to-store.cc.o lix/liblix.so.p/libfetchers_fetchers.cc.o lix/liblix.so.p/libfetchers_git.cc.o lix/liblix.so.p/libfetchers_github.cc.o lix/liblix.so.p/libfetchers_indirect.cc.o lix/liblix.so.p/libfetchers_mercurial.cc.o lix/liblix.so.p/libfetchers_path.cc.o lix/liblix.so.p/libfetchers_registry.cc.o lix/liblix.so.p/libfetchers_tarball.cc.o lix/liblix.so.p/libexpr_attr-path.cc.o lix/liblix.so.p/libexpr_attr-set.cc.o lix/liblix.so.p/libexpr_eval-cache.cc.o lix/liblix.so.p/libexpr_eval-error.cc.o lix/liblix.so.p/libexpr_eval-expr.cc.o lix/liblix.so.p/libexpr_eval-settings.cc.o lix/liblix.so.p/libexpr_eval.cc.o lix/liblix.so.p/libexpr_flake_config.cc.o lix/liblix.so.p/libexpr_flake_flake.cc.o lix/liblix.so.p/libexpr_flake_flakeref.cc.o lix/liblix.so.p/libexpr_flake_lockfile.cc.o lix/liblix.so.p/libexpr_function-trace.cc.o lix/liblix.so.p/libexpr_gc-alloc.cc.o lix/liblix.so.p/libexpr_get-drvs.cc.o lix/liblix.so.p/libexpr_json-to-value.cc.o lix/liblix.so.p/libexpr_nixexpr.cc.o lix/liblix.so.p/libexpr_parser_parser.cc.o lix/liblix.so.p/libexpr_primops.cc.o lix/liblix.so.p/libexpr_primops_context.cc.o lix/liblix.so.p/libexpr_primops_fetchMercurial.cc.o lix/liblix.so.p/libexpr_primops_fetchTree.cc.o lix/liblix.so.p/libexpr_primops_fromTOML.cc.o lix/liblix.so.p/libexpr_print-ambiguous.cc.o lix/liblix.so.p/libexpr_print.cc.o lix/liblix.so.p/libexpr_search-path.cc.o lix/liblix.so.p/libexpr_value-to-json.cc.o lix/liblix.so.p/libexpr_value-to-xml.cc.o lix/liblix.so.p/libexpr_value.cc.o lix/liblix.so.p/libexpr_value_context.cc.o lix/liblix.so.p/libmain_common-args.cc.o lix/liblix.so.p/libmain_crash-handler.cc.o lix/liblix.so.p/libmain_loggers.cc.o lix/liblix.so.p/libmain_progress-bar.cc.o lix/liblix.so.p/libmain_shared.cc.o lix/liblix.so.p/libmain_stack.cc.o lix/liblix.so.p/libcmd_built-path.cc.o lix/liblix.so.p/libcmd_cmd-profiles.cc.o lix/liblix.so.p/libcmd_command.cc.o lix/liblix.so.p/libcmd_common-eval-args.cc.o lix/liblix.so.p/libcmd_editor-for.cc.o lix/liblix.so.p/libcmd_installable-attr-path.cc.o lix/liblix.so.p/libcmd_installable-derived-path.cc.o lix/liblix.so.p/libcmd_installable-flake.cc.o lix/liblix.so.p/libcmd_installable-value.cc.o lix/liblix.so.p/libcmd_installables.cc.o lix/liblix.so.p/libcmd_legacy.cc.o lix/liblix.so.p/libcmd_markdown.cc.o lix/liblix.so.p/libcmd_repl.cc.o lix/liblix.so.p/libcmd_repl-interacter.cc.o -flto -Wl,--as-needed -Wl,--no-undefined -shared -fPIC -Wl,-soname,liblix.so -fsanitize=signed-integer-overflow -fsanitize-undefined-trap-on-error -shared-libsan -pthread -Wl,--no-copy-dt-needed-entries -Wl,-rpath,XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX -Wl,--start-group lix/rust-monocrate/librust_monocrate.a /nix/store/bq2qacjcf5vhab7f70cak0ddk8755nin-aws-sdk-cpp-1.11.647/lib/libaws-cpp-sdk-s3.so /nix/store/bq2qacjcf5vhab7f70cak0ddk8755nin-aws-sdk-cpp-1.11.647/lib/libaws-cpp-sdk-core.so /nix/store/bq2qacjcf5vhab7f70cak0ddk8755nin-aws-sdk-cpp-1.11.647/lib/libaws-cpp-sdk-transfer.so /nix/store/waar2jhcidhmcc0bzfrfh74d19k16fyy-boehm-gc-8.2.8/lib/libgc.so -lpthread -ldl /nix/store/sb2rv4sivgmmgdwszyhjbsb51gs3dpai-brotli-1.2.0-lib/lib/libbrotlicommon.so /nix/store/sb2rv4sivgmmgdwszyhjbsb51gs3dpai-brotli-1.2.0-lib/lib/libbrotlidec.so /nix/store/sb2rv4sivgmmgdwszyhjbsb51gs3dpai-brotli-1.2.0-lib/lib/libbrotlienc.so /nix/store/2c7c3i2gas850ig0ndan426j42x7zx55-capnproto-1.2.0/lib/libcapnp-rpc.so /nix/store/2c7c3i2gas850ig0ndan426j42x7zx55-capnproto-1.2.0/lib/libcapnp.so /nix/store/2c7c3i2gas850ig0ndan426j42x7zx55-capnproto-1.2.0/lib/libkj-async.so /nix/store/2c7c3i2gas850ig0ndan426j42x7zx55-capnproto-1.2.0/lib/libkj.so /nix/store/x5ks2vq49yqrgz404y4x39dmxz4l8s98-libcpuid-0.8.1/lib/libcpuid.so /nix/store/i59cbsr9zwy57hp41pa3wg1cbzm0yjpr-curl-8.18.0/lib/libcurl.so /nix/store/8f68749zl1k0gdn0yf96w7npxg202ldx-editline-1.17.1-unstable-2025-05-24/lib/libeditline.so /nix/store/6myhsg4shn6wvqbh0dznqr5y39sm16a9-libarchive-3.8.4-lib/lib/libarchive.so -latomic /nix/store/abz8pmy2njd4jk7cfv1kzswr612kpi8l-lowdown-2.0.4-lib/lib/liblowdown.so -lm /nix/store/5qrvz1d1f813wcw6b752d4daaqxxbd1r-ncurses-6.6/lib/libncursesw.so /nix/store/p96a7p297gmia8zcy4i72qd45wzw8lh6-openssl-3.6.1/lib/libcrypto.so /nix/store/d945gymnx6pxcz5jiv0ii2w6vq88yk4y-libseccomp-2.6.0-lib/lib/libseccomp.so /nix/store/whs07fdxlw22fi8b3jzd2z871dh41qx6-sqlite-3.51.2/lib/libsqlite3.so -lrt -L/nix/store/5gk010lr12bwp64cm9rj3pj21c0hviw8-rustc-1.93.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/self-contained -lutil -Wl,--end-group
clang++: warning: argument unused during compilation: &#x27;-Wa,--compress-debug-sections&#x27; [-Wunused-command-line-argument]
ninja: build stopped: subcommand failed.</pre>

### `aarch64-darwin`

  :x: 17 packages failed to build:

- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nixpkgs-reviewFull.dist

  :white_check_mark: 34 packages built:

- lix (lixPackageSets.latest.lix, lixPackageSets.lix_2_94.lix, lixPackageSets.stable.lix)
- lix.dev (lixPackageSets.latest.lix.dev, lixPackageSets.lix_2_94.lix.dev, lixPackageSets.stable.lix.dev)
- lix.devdoc (lixPackageSets.latest.lix.devdoc, lixPackageSets.lix_2_94.lix.devdoc, lixPackageSets.stable.lix.devdoc)
- lix.doc (lixPackageSets.latest.lix.doc, lixPackageSets.lix_2_94.lix.doc, lixPackageSets.stable.lix.doc)
- lix.man (lixPackageSets.latest.lix.man, lixPackageSets.lix_2_94.lix.man, lixPackageSets.stable.lix.man)
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_94.colmena, lixPackageSets.stable.colmena)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_94.nix-direnv, lixPackageSets.stable.nix-direnv)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_94.nix-eval-jobs, lixPackageSets.stable.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_94.nix-fast-build, lixPackageSets.stable.nix-fast-build)
- lixPackageSets.latest.nix-fast-build.dist (lixPackageSets.lix_2_94.nix-fast-build.dist, lixPackageSets.stable.nix-fast-build.dist)
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_94.nix-init, lixPackageSets.stable.nix-init)
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist, lixPackageSets.stable.nix-update.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review, lixPackageSets.stable.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist, lixPackageSets.stable.nixpkgs-review.dist)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_94.nixpkgs-reviewFull, lixPackageSets.stable.nixpkgs-reviewFull)
- lixPackageSets.latest.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_94.nixpkgs-reviewFull.dist, lixPackageSets.stable.nixpkgs-reviewFull.dist)
- lixPackageSets.lix_2_93.colmena
- lixPackageSets.lix_2_93.lix
- lixPackageSets.lix_2_93.lix.dev
- lixPackageSets.lix_2_93.lix.devdoc
- lixPackageSets.lix_2_93.lix.doc
- lixPackageSets.lix_2_93.lix.man
- lixPackageSets.lix_2_93.nix-direnv
- lixPackageSets.lix_2_93.nix-eval-jobs
- lixPackageSets.lix_2_93.nix-fast-build
- lixPackageSets.lix_2_93.nix-fast-build.dist
- lixPackageSets.lix_2_93.nix-init
- lixPackageSets.lix_2_93.nix-update
- lixPackageSets.lix_2_93.nix-update.dist
- lixPackageSets.lix_2_93.nixpkgs-review
- lixPackageSets.lix_2_93.nixpkgs-review.dist
- lixPackageSets.lix_2_93.nixpkgs-reviewFull
- lixPackageSets.lix_2_93.nixpkgs-reviewFull.dist

---

Error logs: `aarch64-darwin`

lixPackageSets.git.lix
<pre>SKIPPED [1] ../tests/functional2/commands/test_store_delete/test_unlink.py:17: installables from symlinks to darwin-fake-redirected store paths are broken
SKIPPED [1] ../tests/functional2/commands/test_store_delete/test_unlink.py:46: installables from symlinks to darwin-fake-redirected store paths are broken
SKIPPED [1] ../tests/functional2/cli/test_completions.py:145: SKIP(Hufschmitt 2022-07): Options as CLI-flags currently don&#x27;t have completions
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:117: TODO(raito): we do not support auto completion for custom sub commands for now
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:123: TODO(raito): we do not test flag handling for custom sub commands for now
SKIPPED [2] ../tests/functional2/store/test_xattrs.py:13: xattrs scrubbing is not expected to function outside of Linux
SKIPPED [1] ../tests/functional2/store/test_xattrs.py:27: xattrs scrubbing is not expected to function outside of Linux
SKIPPED [2] ../tests/functional2/store/test_xattrs.py:40: xattrs scrubbing is not expected to function outside of Linux
SKIPPED [1] ../tests/functional2/store/test_xattrs.py:55: xattrs scrubbing is not expected to function outside of Linux
SKIPPED [1] ../tests/functional2/store/test_xattrs.py:75: xattrs scrubbing is not expected to function outside of Linux
SKIPPED [1] ../tests/functional2/store/test_xattrs.py:107: xattrs scrubbing is not expected to function outside of Linux
= 2 failed, 786 passed, 25 skipped, 3 xfailed, 8 warnings in 144.04s (0:02:24) =

Ok:                112
Fail:              1
Skipped:           9

Full log written to /nix/var/nix/b/6k4iwmn14vkc2zi5qmkqfy56iy/source/build/meson-logs/testlog.txt</pre>

Full logs for x86-64_linux: https://gist.github.com/isabelroses/2c89b96aef8760ee6e616d61951f4194
Full logs for aarch64_darwin: https://gist.github.com/isabelroses/baab841718897b6064ce860959fb5672
