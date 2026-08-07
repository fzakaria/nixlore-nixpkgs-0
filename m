From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.cohttp:_6.2.1_=E2=86=92_6.2.2?=
Date: Fri, 07 Aug 2026 17:48:54 +0000
Message-ID: <550127.c5220309186@nixpkgs.nixlore.dev>
In-Reply-To: <550127@nixpkgs.nixlore.dev>
References: <550127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550127#issuecomment-5220309186
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550127`
Commit: [`5b2aeeaee1b49b7ddde84c3882b4dd9f1800ad25`](https://github.com/NixOS/nixpkgs/commit/5b2aeeaee1b49b7ddde84c3882b4dd9f1800ad25) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b2aeeaee1b49b7ddde84c3882b4dd9f1800ad25..pull/550127/head))
Merge: [`c3c30ae8f09a3aed64ddd12eb7ff6cdf1bee956b`](https://github.com/NixOS/nixpkgs/commit/c3c30ae8f09a3aed64ddd12eb7ff6cdf1bee956b)

Triggered by @stepbrobd (81826728)
Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/31202496083/attempts/1

---
### `x86_64-linux`
:white_check_mark: 87 packages built:

- dune-release (ocamlPackages.dune-release)
- gradescope-submit
- ocamlPackages.async_rpc_websocket (ocamlPackages.janeStreet.async_rpc_websocket)
- ocamlPackages.cohttp
- ocamlPackages.cohttp-async
- ocamlPackages.cohttp-async_5_3
- ocamlPackages.cohttp-eio
- ocamlPackages.cohttp-lwt
- ocamlPackages.cohttp-lwt-jsoo
- ocamlPackages.cohttp-lwt-unix
- ocamlPackages.cohttp-lwt_5_3
- ocamlPackages.cohttp-server-lwt-unix
- ocamlPackages.cohttp-top
- ocamlPackages.cohttp_5_3
- ocamlPackages.cohttp_async_websocket (ocamlPackages.janeStreet.cohttp_async_websocket)
- ocamlPackages.cohttp_static_handler (ocamlPackages.janeStreet.cohttp_static_handler)
- ocamlPackages.curly
- ocamlPackages.eliom
- ocamlPackages.get-activity
- ocamlPackages.get-activity-lib
- ocamlPackages.github
- ocamlPackages.github-jsoo
- ocamlPackages.github-unix
- ocamlPackages.gitlab
- ocamlPackages.gitlab-jsoo
- ocamlPackages.gitlab-unix
- ocamlPackages.graphql-cohttp
- ocamlPackages.http
- ocamlPackages.irmin-git
- ocamlPackages.irmin-graphql
- ocamlPackages.irmin-mirage-git
- ocamlPackages.irmin-mirage-graphql
- ocamlPackages.letsencrypt-app
- ocamlPackages.magic-trace
- ocamlPackages.ocsigen-start
- ocamlPackages.ocsigen-toolkit
- ocamlPackages.ocsigen_server
- ocamlPackages.ocsipersist-pgsql-config
- ocamlPackages.ocsipersist-sqlite-config
- ocamlPackages.paf-cohttp
- ocamlPackages.prometheus-app
- ocamlPackages.telegraml
- ocamlPackages.webmachine
- ocamlPackages_latest.async_rpc_websocket (ocamlPackages_latest.janeStreet.async_rpc_websocket)
- ocamlPackages_latest.cohttp
- ocamlPackages_latest.cohttp-async
- ocamlPackages_latest.cohttp-async_5_3
- ocamlPackages_latest.cohttp-eio
- ocamlPackages_latest.cohttp-lwt
- ocamlPackages_latest.cohttp-lwt-jsoo
- ocamlPackages_latest.cohttp-lwt-unix
- ocamlPackages_latest.cohttp-lwt_5_3
- ocamlPackages_latest.cohttp-server-lwt-unix
- ocamlPackages_latest.cohttp-top
- ocamlPackages_latest.cohttp_5_3
- ocamlPackages_latest.cohttp_async_websocket (ocamlPackages_latest.janeStreet.cohttp_async_websocket)
- ocamlPackages_latest.cohttp_static_handler (ocamlPackages_latest.janeStreet.cohttp_static_handler)
- ocamlPackages_latest.curly
- ocamlPackages_latest.dune-release
- ocamlPackages_latest.eliom
- ocamlPackages_latest.get-activity
- ocamlPackages_latest.get-activity-lib
- ocamlPackages_latest.github
- ocamlPackages_latest.github-jsoo
- ocamlPackages_latest.github-unix
- ocamlPackages_latest.gitlab
- ocamlPackages_latest.gitlab-jsoo
- ocamlPackages_latest.gitlab-unix
- ocamlPackages_latest.graphql-cohttp
- ocamlPackages_latest.http
- ocamlPackages_latest.irmin-git
- ocamlPackages_latest.irmin-graphql
- ocamlPackages_latest.irmin-mirage-git
- ocamlPackages_latest.irmin-mirage-graphql
- ocamlPackages_latest.letsencrypt-app
- ocamlPackages_latest.magic-trace
- ocamlPackages_latest.ocsigen-start
- ocamlPackages_latest.ocsigen-toolkit
- ocamlPackages_latest.ocsigen_server
- ocamlPackages_latest.ocsipersist-pgsql-config
- ocamlPackages_latest.ocsipersist-sqlite-config
- ocamlPackages_latest.paf-cohttp
- ocamlPackages_latest.prometheus-app
- ocamlPackages_latest.telegraml
- ocamlPackages_latest.webmachine
- opam-publish
- seppo

---
### `aarch64-linux`
:x: 2 packages failed to build:

- ocamlPackages.magic-trace
- ocamlPackages_latest.magic-trace
:white_check_mark: 85 packages built:

- dune-release (ocamlPackages.dune-release)
- gradescope-submit
- ocamlPackages.async_rpc_websocket (ocamlPackages.janeStreet.async_rpc_websocket)
- ocamlPackages.cohttp
- ocamlPackages.cohttp-async
- ocamlPackages.cohttp-async_5_3
- ocamlPackages.cohttp-eio
- ocamlPackages.cohttp-lwt
- ocamlPackages.cohttp-lwt-jsoo
- ocamlPackages.cohttp-lwt-unix
- ocamlPackages.cohttp-lwt_5_3
- ocamlPackages.cohttp-server-lwt-unix
- ocamlPackages.cohttp-top
- ocamlPackages.cohttp_5_3
- ocamlPackages.cohttp_async_websocket (ocamlPackages.janeStreet.cohttp_async_websocket)
- ocamlPackages.cohttp_static_handler (ocamlPackages.janeStreet.cohttp_static_handler)
- ocamlPackages.curly
- ocamlPackages.eliom
- ocamlPackages.get-activity
- ocamlPackages.get-activity-lib
- ocamlPackages.github
- ocamlPackages.github-jsoo
- ocamlPackages.github-unix
- ocamlPackages.gitlab
- ocamlPackages.gitlab-jsoo
- ocamlPackages.gitlab-unix
- ocamlPackages.graphql-cohttp
- ocamlPackages.http
- ocamlPackages.irmin-git
- ocamlPackages.irmin-graphql
- ocamlPackages.irmin-mirage-git
- ocamlPackages.irmin-mirage-graphql
- ocamlPackages.letsencrypt-app
- ocamlPackages.ocsigen-start
- ocamlPackages.ocsigen-toolkit
- ocamlPackages.ocsigen_server
- ocamlPackages.ocsipersist-pgsql-config
- ocamlPackages.ocsipersist-sqlite-config
- ocamlPackages.paf-cohttp
- ocamlPackages.prometheus-app
- ocamlPackages.telegraml
- ocamlPackages.webmachine
- ocamlPackages_latest.async_rpc_websocket (ocamlPackages_latest.janeStreet.async_rpc_websocket)
- ocamlPackages_latest.cohttp
- ocamlPackages_latest.cohttp-async
- ocamlPackages_latest.cohttp-async_5_3
- ocamlPackages_latest.cohttp-eio
- ocamlPackages_latest.cohttp-lwt
- ocamlPackages_latest.cohttp-lwt-jsoo
- ocamlPackages_latest.cohttp-lwt-unix
- ocamlPackages_latest.cohttp-lwt_5_3
- ocamlPackages_latest.cohttp-server-lwt-unix
- ocamlPackages_latest.cohttp-top
- ocamlPackages_latest.cohttp_5_3
- ocamlPackages_latest.cohttp_async_websocket (ocamlPackages_latest.janeStreet.cohttp_async_websocket)
- ocamlPackages_latest.cohttp_static_handler (ocamlPackages_latest.janeStreet.cohttp_static_handler)
- ocamlPackages_latest.curly
- ocamlPackages_latest.dune-release
- ocamlPackages_latest.eliom
- ocamlPackages_latest.get-activity
- ocamlPackages_latest.get-activity-lib
- ocamlPackages_latest.github
- ocamlPackages_latest.github-jsoo
- ocamlPackages_latest.github-unix
- ocamlPackages_latest.gitlab
- ocamlPackages_latest.gitlab-jsoo
- ocamlPackages_latest.gitlab-unix
- ocamlPackages_latest.graphql-cohttp
- ocamlPackages_latest.http
- ocamlPackages_latest.irmin-git
- ocamlPackages_latest.irmin-graphql
- ocamlPackages_latest.irmin-mirage-git
- ocamlPackages_latest.irmin-mirage-graphql
- ocamlPackages_latest.letsencrypt-app
- ocamlPackages_latest.ocsigen-start
- ocamlPackages_latest.ocsigen-toolkit
- ocamlPackages_latest.ocsigen_server
- ocamlPackages_latest.ocsipersist-pgsql-config
- ocamlPackages_latest.ocsipersist-sqlite-config
- ocamlPackages_latest.paf-cohttp
- ocamlPackages_latest.prometheus-app
- ocamlPackages_latest.telegraml
- ocamlPackages_latest.webmachine
- opam-publish
- seppo

---
### `aarch64-darwin` (sandbox = true)
:x: 12 packages failed to build:

- ocamlPackages.async_rpc_websocket (ocamlPackages.janeStreet.async_rpc_websocket)
- ocamlPackages.cohttp-async
- ocamlPackages.cohttp-async_5_3
- ocamlPackages.cohttp-eio
- ocamlPackages.cohttp_async_websocket (ocamlPackages.janeStreet.cohttp_async_websocket)
- ocamlPackages.cohttp_static_handler (ocamlPackages.janeStreet.cohttp_static_handler)
- ocamlPackages_latest.async_rpc_websocket (ocamlPackages_latest.janeStreet.async_rpc_websocket)
- ocamlPackages_latest.cohttp-async
- ocamlPackages_latest.cohttp-async_5_3
- ocamlPackages_latest.cohttp-eio
- ocamlPackages_latest.cohttp_async_websocket (ocamlPackages_latest.janeStreet.cohttp_async_websocket)
- ocamlPackages_latest.cohttp_static_handler (ocamlPackages_latest.janeStreet.cohttp_static_handler)
:white_check_mark: 65 packages built:

- gradescope-submit
- ocamlPackages.cohttp
- ocamlPackages.cohttp-lwt
- ocamlPackages.cohttp-lwt-jsoo
- ocamlPackages.cohttp-lwt-unix
- ocamlPackages.cohttp-lwt_5_3
- ocamlPackages.cohttp-server-lwt-unix
- ocamlPackages.cohttp-top
- ocamlPackages.cohttp_5_3
- ocamlPackages.eliom
- ocamlPackages.github
- ocamlPackages.github-jsoo
- ocamlPackages.github-unix
- ocamlPackages.gitlab
- ocamlPackages.gitlab-jsoo
- ocamlPackages.gitlab-unix
- ocamlPackages.graphql-cohttp
- ocamlPackages.http
- ocamlPackages.irmin-git
- ocamlPackages.irmin-graphql
- ocamlPackages.irmin-mirage-git
- ocamlPackages.irmin-mirage-graphql
- ocamlPackages.letsencrypt-app
- ocamlPackages.ocsigen-start
- ocamlPackages.ocsigen-toolkit
- ocamlPackages.ocsigen_server
- ocamlPackages.ocsipersist-pgsql-config
- ocamlPackages.ocsipersist-sqlite-config
- ocamlPackages.paf-cohttp
- ocamlPackages.prometheus-app
- ocamlPackages.telegraml
- ocamlPackages.webmachine
- ocamlPackages_latest.cohttp
- ocamlPackages_latest.cohttp-lwt
- ocamlPackages_latest.cohttp-lwt-jsoo
- ocamlPackages_latest.cohttp-lwt-unix
- ocamlPackages_latest.cohttp-lwt_5_3
- ocamlPackages_latest.cohttp-server-lwt-unix
- ocamlPackages_latest.cohttp-top
- ocamlPackages_latest.cohttp_5_3
- ocamlPackages_latest.eliom
- ocamlPackages_latest.github
- ocamlPackages_latest.github-jsoo
- ocamlPackages_latest.github-unix
- ocamlPackages_latest.gitlab
- ocamlPackages_latest.gitlab-jsoo
- ocamlPackages_latest.gitlab-unix
- ocamlPackages_latest.graphql-cohttp
- ocamlPackages_latest.http
- ocamlPackages_latest.irmin-git
- ocamlPackages_latest.irmin-graphql
- ocamlPackages_latest.irmin-mirage-git
- ocamlPackages_latest.irmin-mirage-graphql
- ocamlPackages_latest.letsencrypt-app
- ocamlPackages_latest.ocsigen-start
- ocamlPackages_latest.ocsigen-toolkit
- ocamlPackages_latest.ocsigen_server
- ocamlPackages_latest.ocsipersist-pgsql-config
- ocamlPackages_latest.ocsipersist-sqlite-config
- ocamlPackages_latest.paf-cohttp
- ocamlPackages_latest.prometheus-app
- ocamlPackages_latest.telegraml
- ocamlPackages_latest.webmachine
- opam-publish
- seppo
