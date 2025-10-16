From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clementine, qjson, liblastfm: fix build failure with cmake 4
Date: Thu, 16 Oct 2025 03:34:40 +0000
Message-ID: <452435.c3409037045@nixpkgs.nixlore.dev>
In-Reply-To: <452435@nixpkgs.nixlore.dev>
References: <452435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452435#issuecomment-3409037045
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452435`
Commit: [`a116a20da1b8177958b28a02eedc7a0864b2b9e5`](https://github.com/NixOS/nixpkgs/commit/a116a20da1b8177958b28a02eedc7a0864b2b9e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a116a20da1b8177958b28a02eedc7a0864b2b9e5..pull/452435/head))
Merge: [`497b764cafe46dd65543757e0e9b8abfc2be142b`](https://github.com/NixOS/nixpkgs/commit/497b764cafe46dd65543757e0e9b8abfc2be142b)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/18549160874

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- clementine
- libsForQt5.liblastfm (plasma5Packages.liblastfm)
- libsForQt5.qjson (plasma5Packages.qjson)

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- clementine
- libsForQt5.liblastfm (plasma5Packages.liblastfm)
- libsForQt5.qjson (plasma5Packages.qjson)

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- libsForQt5.liblastfm (plasma5Packages.liblastfm)
- libsForQt5.qjson (plasma5Packages.qjson)

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- libsForQt5.liblastfm (plasma5Packages.liblastfm)
- libsForQt5.qjson (plasma5Packages.qjson)
