From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] aws-*: Update
Date: Tue, 17 Mar 2026 04:21:35 +0000
Message-ID: <500516.c4072238107@nixpkgs.nixlore.dev>
In-Reply-To: <500516@nixpkgs.nixlore.dev>
References: <500516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500516#issuecomment-4072238107
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500516 -p aws-c-auth -p aws-c-cal -p aws-c-common -p aws-c-compression -p aws-c-event-stream -p aws-c-http -p aws-c-io -p aws-c-mqtt -p aws-c-s3 -p aws-checksums -p aws-crt-cpp -p aws-sdk-cpp -p s2n-tls`
Commit: [`1644e51d97161dafe0e4f39ba2ff01c7e1c67fc8`](https://github.com/NixOS/nixpkgs/commit/1644e51d97161dafe0e4f39ba2ff01c7e1c67fc8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1644e51d97161dafe0e4f39ba2ff01c7e1c67fc8..pull/500516/head))
Merge: [`cd7f7fac595b4bf9cd5b1e7975bf69a41ecd6c4e`](https://github.com/NixOS/nixpkgs/commit/cd7f7fac595b4bf9cd5b1e7975bf69a41ecd6c4e)

Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/23170882267

---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- aws-c-auth
- aws-c-cal
- aws-c-common
- aws-c-compression
- aws-c-event-stream
- aws-c-http
- aws-c-io
- aws-c-mqtt
- aws-c-s3
- aws-checksums
- aws-crt-cpp
- aws-crt-cpp.dev (aws-crt-cpp.dev.dev)
- aws-sdk-cpp
- aws-sdk-cpp.dev (aws-sdk-cpp.dev.dev)
- s2n-tls
- s2n-tls.dev (s2n-tls.dev.dev)

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- aws-sdk-cpp
- aws-sdk-cpp.dev (aws-sdk-cpp.dev.dev)

  :white_check_mark: 14 packages built:

- aws-c-auth
- aws-c-cal
- aws-c-common
- aws-c-compression
- aws-c-event-stream
- aws-c-http
- aws-c-io
- aws-c-mqtt
- aws-c-s3
- aws-checksums
- aws-crt-cpp
- aws-crt-cpp.dev (aws-crt-cpp.dev.dev)
- s2n-tls
- s2n-tls.dev (s2n-tls.dev.dev)

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 14 packages failed to build:

- aws-c-auth
- aws-c-cal
- aws-c-common
- aws-c-compression
- aws-c-event-stream
- aws-c-http
- aws-c-io
- aws-c-mqtt
- aws-c-s3
- aws-checksums
- aws-crt-cpp
- aws-crt-cpp.dev (aws-crt-cpp.dev.dev)
- aws-sdk-cpp
- aws-sdk-cpp.dev (aws-sdk-cpp.dev.dev)

  :white_check_mark: 2 packages built:

- s2n-tls
- s2n-tls.dev (s2n-tls.dev.dev)

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 14 packages failed to build:

- aws-c-auth
- aws-c-cal
- aws-c-common
- aws-c-compression
- aws-c-event-stream
- aws-c-http
- aws-c-io
- aws-c-mqtt
- aws-c-s3
- aws-checksums
- aws-crt-cpp
- aws-crt-cpp.dev (aws-crt-cpp.dev.dev)
- aws-sdk-cpp
- aws-sdk-cpp.dev (aws-sdk-cpp.dev.dev)

  :white_check_mark: 2 packages built:

- s2n-tls
- s2n-tls.dev (s2n-tls.dev.dev)
