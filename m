From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clementine, qjson, liblastfm: fix build failure with cmake 4
Date: Sun, 19 Oct 2025 01:08:32 +0000
Message-ID: <452435.c3419112607@nixpkgs.nixlore.dev>
In-Reply-To: <452435@nixpkgs.nixlore.dev>
References: <452435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452435#issuecomment-3419112607
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452435`
Commit: [`e5cb53f643429ce434a43b090b76c4677f34670c`](https://github.com/NixOS/nixpkgs/commit/e5cb53f643429ce434a43b090b76c4677f34670c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e5cb53f643429ce434a43b090b76c4677f34670c..pull/452435/head))
Merge: [`895e755b0660ae3926e83165287af224ab15855d`](https://github.com/NixOS/nixpkgs/commit/895e755b0660ae3926e83165287af224ab15855d)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18623179191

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
