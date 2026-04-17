From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngtcp2-gnutls: 1.22.0 -> 1.22.1
Date: Fri, 17 Apr 2026 23:21:01 +0000
Message-ID: <510597.r4132721582@nixpkgs.nixlore.dev>
In-Reply-To: <510597@nixpkgs.nixlore.dev>
References: <510597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510597#pullrequestreview-4132721582
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510597 -p ngtcp2-gnutls -p ngtcp2-gnutls.passthru.tests`
Commit: [`96877033562bf0e7dad5a336ec70b6d76d7f6397`](https://github.com/NixOS/nixpkgs/commit/96877033562bf0e7dad5a336ec70b6d76d7f6397) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96877033562bf0e7dad5a336ec70b6d76d7f6397..pull/510597/head))
Merge: [`67b958c63e96cbdbecc35475dfb0fd5d386725c5`](https://github.com/NixOS/nixpkgs/commit/67b958c63e96cbdbecc35475dfb0fd5d386725c5)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/24590064516

---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- ngtcp2-gnutls
- ngtcp2-gnutls.dev (ngtcp2-gnutls.dev.dev)
- ngtcp2-gnutls.passthru.tests.curlWithGnuTls
- ngtcp2-gnutls.passthru.tests.curlWithGnuTls.bin (ngtcp2-gnutls.passthru.tests.curlWithGnuTls.bin.bin, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.bin.debug, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.bin.dev, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.bin.devdoc, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.bin.man)
- ngtcp2-gnutls.passthru.tests.curlWithGnuTls.debug (ngtcp2-gnutls.passthru.tests.curlWithGnuTls.debug.bin, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.debug.debug, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.debug.dev, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.debug.devdoc, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.debug.man)
- ngtcp2-gnutls.passthru.tests.curlWithGnuTls.dev (ngtcp2-gnutls.passthru.tests.curlWithGnuTls.dev.bin, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.dev.debug, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.dev.dev, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.dev.devdoc, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.dev.man)
- ngtcp2-gnutls.passthru.tests.curlWithGnuTls.devdoc (ngtcp2-gnutls.passthru.tests.curlWithGnuTls.devdoc.bin, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.devdoc.debug, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.devdoc.dev, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.devdoc.devdoc, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.devdoc.man)
- ngtcp2-gnutls.passthru.tests.curlWithGnuTls.man (ngtcp2-gnutls.passthru.tests.curlWithGnuTls.man.bin, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.man.debug, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.man.dev, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.man.devdoc, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.man.man)
- ngtcp2-gnutls.passthru.tests.deps
- ngtcp2-gnutls.passthru.tests.kea
- ngtcp2-gnutls.passthru.tests.knot
- ngtcp2-gnutls.passthru.tests.knot-resolver-manager_6
- ngtcp2-gnutls.passthru.tests.knot-resolver-manager_6.dist (ngtcp2-gnutls.passthru.tests.knot-resolver-manager_6.dist.dist)
- ngtcp2-gnutls.passthru.tests.knot-resolver_5
- ngtcp2-gnutls.passthru.tests.knot-resolver_5.dev (ngtcp2-gnutls.passthru.tests.knot-resolver_5.dev.dev)
- ngtcp2-gnutls.passthru.tests.prometheus-exporter

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- ngtcp2-gnutls.passthru.tests.kea
- ngtcp2-gnutls.passthru.tests.knot
- ngtcp2-gnutls.passthru.tests.prometheus-exporter

  :white_check_mark: 13 packages built:

- ngtcp2-gnutls
- ngtcp2-gnutls.dev (ngtcp2-gnutls.dev.dev)
- ngtcp2-gnutls.passthru.tests.curlWithGnuTls
- ngtcp2-gnutls.passthru.tests.curlWithGnuTls.bin (ngtcp2-gnutls.passthru.tests.curlWithGnuTls.bin.bin, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.bin.debug, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.bin.dev, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.bin.devdoc, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.bin.man)
- ngtcp2-gnutls.passthru.tests.curlWithGnuTls.debug (ngtcp2-gnutls.passthru.tests.curlWithGnuTls.debug.bin, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.debug.debug, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.debug.dev, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.debug.devdoc, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.debug.man)
- ngtcp2-gnutls.passthru.tests.curlWithGnuTls.dev (ngtcp2-gnutls.passthru.tests.curlWithGnuTls.dev.bin, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.dev.debug, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.dev.dev, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.dev.devdoc, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.dev.man)
- ngtcp2-gnutls.passthru.tests.curlWithGnuTls.devdoc (ngtcp2-gnutls.passthru.tests.curlWithGnuTls.devdoc.bin, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.devdoc.debug, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.devdoc.dev, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.devdoc.devdoc, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.devdoc.man)
- ngtcp2-gnutls.passthru.tests.curlWithGnuTls.man (ngtcp2-gnutls.passthru.tests.curlWithGnuTls.man.bin, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.man.debug, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.man.dev, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.man.devdoc, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.man.man)
- ngtcp2-gnutls.passthru.tests.deps
- ngtcp2-gnutls.passthru.tests.knot-resolver-manager_6
- ngtcp2-gnutls.passthru.tests.knot-resolver-manager_6.dist (ngtcp2-gnutls.passthru.tests.knot-resolver-manager_6.dist.dist)
- ngtcp2-gnutls.passthru.tests.knot-resolver_5
- ngtcp2-gnutls.passthru.tests.knot-resolver_5.dev (ngtcp2-gnutls.passthru.tests.knot-resolver_5.dev.dev)

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- ngtcp2-gnutls.passthru.tests.knot-resolver_5
- ngtcp2-gnutls.passthru.tests.knot-resolver_5.dev (ngtcp2-gnutls.passthru.tests.knot-resolver_5.dev.dev)

  :white_check_mark: 7 packages built:

- ngtcp2-gnutls
- ngtcp2-gnutls.dev (ngtcp2-gnutls.dev.dev)
- ngtcp2-gnutls.passthru.tests.curlWithGnuTls
- ngtcp2-gnutls.passthru.tests.curlWithGnuTls.bin (ngtcp2-gnutls.passthru.tests.curlWithGnuTls.bin.bin, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.bin.dev, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.bin.devdoc, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.bin.man)
- ngtcp2-gnutls.passthru.tests.curlWithGnuTls.dev (ngtcp2-gnutls.passthru.tests.curlWithGnuTls.dev.bin, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.dev.dev, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.dev.devdoc, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.dev.man)
- ngtcp2-gnutls.passthru.tests.curlWithGnuTls.devdoc (ngtcp2-gnutls.passthru.tests.curlWithGnuTls.devdoc.bin, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.devdoc.dev, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.devdoc.devdoc, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.devdoc.man)
- ngtcp2-gnutls.passthru.tests.curlWithGnuTls.man (ngtcp2-gnutls.passthru.tests.curlWithGnuTls.man.bin, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.man.dev, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.man.devdoc, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.man.man)

---

Error logs: `x86_64-darwin`

ngtcp2-gnutls.passthru.tests.knot-resolver_5
<pre>[33-35/35] 🌓 unit - knot-resolver:unit.module                                             0/30s
33/35 unit - knot-resolver:unit.module                                     OK              0.49s
[34-35/35] 🌔 unit - knot-resolver:unit.zonecut                                            0/30s
34/35 unit - knot-resolver:unit.utils                                      OK              0.30s
[35/35] 🌕 unit - knot-resolver:unit.zonecut                                               0/30s
[35/35] 🌖 unit - knot-resolver:unit.zonecut                                               0/30s
35/35 unit - knot-resolver:unit.zonecut                                    OK              0.25s

Summary of Failures:

13/35 postinstall+config - knot-resolver:config.http.doh           FAIL            1.36s   exit status 1
14/35 postinstall+config+skip_asan - knot-resolver:config.http.tls FAIL            1.19s   exit status 2
15/35 postinstall+config - knot-resolver:config.daf_http           FAIL            2.18s   exit status 1
17/35 postinstall+config - knot-resolver:config.policy             FAIL            0.75s   exit status 2

Ok:                28
Fail:              4
Skipped:           3

Full log written to /nix/build/nix-3925-1674136064/knot-resolver-5.7.6/build/meson-logs/testlog.txt</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- ngtcp2-gnutls.passthru.tests.knot-resolver_5
- ngtcp2-gnutls.passthru.tests.knot-resolver_5.dev (ngtcp2-gnutls.passthru.tests.knot-resolver_5.dev.dev)

  :white_check_mark: 7 packages built:

- ngtcp2-gnutls
- ngtcp2-gnutls.dev (ngtcp2-gnutls.dev.dev)
- ngtcp2-gnutls.passthru.tests.curlWithGnuTls
- ngtcp2-gnutls.passthru.tests.curlWithGnuTls.bin (ngtcp2-gnutls.passthru.tests.curlWithGnuTls.bin.bin, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.bin.dev, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.bin.devdoc, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.bin.man)
- ngtcp2-gnutls.passthru.tests.curlWithGnuTls.dev (ngtcp2-gnutls.passthru.tests.curlWithGnuTls.dev.bin, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.dev.dev, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.dev.devdoc, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.dev.man)
- ngtcp2-gnutls.passthru.tests.curlWithGnuTls.devdoc (ngtcp2-gnutls.passthru.tests.curlWithGnuTls.devdoc.bin, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.devdoc.dev, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.devdoc.devdoc, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.devdoc.man)
- ngtcp2-gnutls.passthru.tests.curlWithGnuTls.man (ngtcp2-gnutls.passthru.tests.curlWithGnuTls.man.bin, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.man.dev, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.man.devdoc, ngtcp2-gnutls.passthru.tests.curlWithGnuTls.man.man)

---

Error logs: `aarch64-darwin`

ngtcp2-gnutls.passthru.tests.knot-resolver_5
<pre>[33-34/35] 🌘 postinstall+config - knot-resolver:config.worker                             0/30s
[33-35/35] 🌑 postinstall+config - knot-resolver:config.worker                             0/30s
33/35 unit - knot-resolver:unit.utils                                      OK              0.02s
[34-35/35] 🌒 postinstall+config - knot-resolver:config.worker                             0/30s
34/35 unit - knot-resolver:unit.zonecut                                    OK              0.01s
[35/35] 🌓 postinstall+config - knot-resolver:config.worker                                0/30s
35/35 postinstall+config - knot-resolver:config.worker                     OK              0.43s

Summary of Failures:

12/35 postinstall+config - knot-resolver:config.http.doh           FAIL            0.14s   exit status 1
13/35 postinstall+config - knot-resolver:config.daf_http           FAIL            0.26s   exit status 1
15/35 postinstall+config+skip_asan - knot-resolver:config.http.tls FAIL            0.15s   exit status 2
16/35 postinstall+config - knot-resolver:config.policy             FAIL            0.11s   exit status 2

Ok:                28
Fail:              4
Skipped:           3

Full log written to /nix/build/nix-5199-640413287/knot-resolver-5.7.6/build/meson-logs/testlog.txt</pre>

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
