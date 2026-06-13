From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.google-play-scraper: init at 1.2.7, python3Packages.shelljob: init at 0.6.3, python3Packages.apksigtool: init at 0.1.0, python3Packages.httptools: init at 5.0.0, python3Packages.libsast: init at 3.1.8, mobsf: init at 4.5.2
Date: Sat, 13 Jun 2026 23:33:36 +0000
Message-ID: <435936.c4700111909@nixpkgs.nixlore.dev>
In-Reply-To: <435936@nixpkgs.nixlore.dev>
References: <435936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435936#issuecomment-4700111909
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`e4d85fb`](https://github.com/Defelo/nixpkgs-review-gha/commit/e4d85fb8b5a01c682542fa455775fee7804edfb0))

Command: `nixpkgs-review pr 435936`
Commit: [`15ffae80d38e429232898fefe767b2e31a1ec0fc`](https://github.com/NixOS/nixpkgs/commit/15ffae80d38e429232898fefe767b2e31a1ec0fc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/15ffae80d38e429232898fefe767b2e31a1ec0fc..pull/435936/head))
Merge: [`0100cdcd7ee2f26e9adc3b37727d332b9ce7d5ab`](https://github.com/NixOS/nixpkgs/commit/0100cdcd7ee2f26e9adc3b37727d332b9ce7d5ab)

Triggered by @felbinger (26925347)
Logs: https://github.com/felbinger/nixpkgs-review-gha/actions/runs/27482234978/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- python314Packages.apksigtool
:white_check_mark: 10 packages built:

- mobsf
- python313Packages.apksigtool
- python313Packages.google-play-scraper
- python313Packages.http-tools
- python313Packages.libsast
- python313Packages.shelljob
- python314Packages.google-play-scraper
- python314Packages.http-tools
- python314Packages.libsast
- python314Packages.shelljob

---
### `aarch64-linux`
:x: 4 packages failed to build:

- mobsf
- python313Packages.libsast
- python314Packages.apksigtool
- python314Packages.libsast
:white_check_mark: 7 packages built:

- python313Packages.apksigtool
- python313Packages.google-play-scraper
- python313Packages.http-tools
- python313Packages.shelljob
- python314Packages.google-play-scraper
- python314Packages.http-tools
- python314Packages.shelljob

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- python314Packages.apksigtool
- python314Packages.shelljob
:white_check_mark: 8 packages built:

- python313Packages.apksigtool
- python313Packages.google-play-scraper
- python313Packages.http-tools
- python313Packages.libsast
- python313Packages.shelljob
- python314Packages.google-play-scraper
- python314Packages.http-tools
- python314Packages.libsast

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- python314Packages.apksigtool
:white_check_mark: 9 packages built:

- python313Packages.apksigtool
- python313Packages.google-play-scraper
- python313Packages.http-tools
- python313Packages.libsast
- python313Packages.shelljob
- python314Packages.google-play-scraper
- python314Packages.http-tools
- python314Packages.libsast
- python314Packages.shelljob
