From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] evince: 48.1 -> 48.4
Date: Fri, 22 May 2026 14:58:45 +0000
Message-ID: <522872.c4519809489@nixpkgs.nixlore.dev>
In-Reply-To: <522872@nixpkgs.nixlore.dev>
References: <522872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522872#issuecomment-4519809489
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522872`
Commit: [`837e9d61303079f52c21e3da2ffebbc5cdf8c91e`](https://github.com/NixOS/nixpkgs/commit/837e9d61303079f52c21e3da2ffebbc5cdf8c91e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/837e9d61303079f52c21e3da2ffebbc5cdf8c91e..pull/522872/head))
Merge: [`3eaf46a561f6cbb1fae5deaf0e597cc297331f6f`](https://github.com/NixOS/nixpkgs/commit/3eaf46a561f6cbb1fae5deaf0e597cc297331f6f)

Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/26294796880

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- glom
- glom.dev
- glom.devdoc
- glom.doc
- glom.lib

  :x: 2 packages failed to build:

- hqplayer-desktop
- hqplayer-desktop.doc

  :white_check_mark: 7 packages built:

- denemo
- evince
- evince.dev
- evince.devdoc
- phosh
- phosh-mobile-settings
- sushi

---
### `aarch64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- glom
- glom.dev
- glom.devdoc
- glom.doc
- glom.lib

  :x: 2 packages failed to build:

- hqplayer-desktop
- hqplayer-desktop.doc

  :white_check_mark: 7 packages built:

- denemo
- evince
- evince.dev
- evince.devdoc
- phosh
- phosh-mobile-settings
- sushi

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- evince
- evince.dev
- evince.devdoc

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- evince
- evince.dev
- evince.devdoc
