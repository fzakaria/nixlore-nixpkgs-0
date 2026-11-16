From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galene: 1.2.1 -> 1.2.2
Date: Mon, 16 Nov 2026 00:22:47 +0000
Message-ID: <588805.c6903889936@nixpkgs.nixlore.dev>
In-Reply-To: <588805@nixpkgs.nixlore.dev>
References: <588805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588805#issuecomment-6903889936
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`e9e0d4e`](https://github.com/Defelo/nixpkgs-review-gha/commit/e9e0d4ed67929fb223fc0f71f06b73495e6ea4d1))

Command: `nixpkgs-review pr 588805 -a galene.tests`
Commit: [`d6164da41af89b362106dea9deb0f342a27f3dd9`](https://github.com/NixOS/nixpkgs/commit/d6164da41af89b362106dea9deb0f342a27f3dd9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d6164da41af89b362106dea9deb0f342a27f3dd9..pull/588805/head))
Merge: [`88ac6bef568394853d375ea1804dfce4c739e20d`](https://github.com/NixOS/nixpkgs/commit/88ac6bef568394853d375ea1804dfce4c739e20d)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/43777262246/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- galene.tests.stream

  :white_check_mark: 3 packages built:

- galene
- galene.tests.basic
- galene.tests.file-transfer

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- galene.tests.basic
- galene.tests.file-transfer
- galene.tests.stream

  :white_check_mark: 1 package built:

- galene
