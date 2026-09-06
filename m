From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.google-play-scraper: init at 1.2.7, python3Packages.shelljob: init at 0.6.3, python3Packages.apksigtool: init at 0.1.0, python3Packages.httptools: init at 5.0.0, python3Packages.libsast: init at 3.1.8, mobsf: init at 4.5.2
Date: Sun, 06 Sep 2026 17:30:26 +0000
Message-ID: <435936.c5560927841@nixpkgs.nixlore.dev>
In-Reply-To: <435936@nixpkgs.nixlore.dev>
References: <435936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435936#issuecomment-5560927841
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 435936`
Commit: [`e2c756987cbc854cd87b065f3ca6fd2869d4f91b`](https://github.com/NixOS/nixpkgs/commit/e2c756987cbc854cd87b065f3ca6fd2869d4f91b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e2c756987cbc854cd87b065f3ca6fd2869d4f91b..pull/435936/head))
Merge: [`c97956db104ab404662f151449bf5e53bbcd4f0e`](https://github.com/NixOS/nixpkgs/commit/c97956db104ab404662f151449bf5e53bbcd4f0e)

Triggered by @felbinger (26925347)
Logs: https://github.com/felbinger/nixpkgs-review-gha/actions/runs/34048584350/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- python313Packages.apksigtool
:white_check_mark: 12 packages built:

- mobsf
- python313Packages.google-play-scraper
- python313Packages.http-tools
- python313Packages.ip2location
- python313Packages.libsast
- python313Packages.shelljob
- python314Packages.apksigtool
- python314Packages.google-play-scraper
- python314Packages.http-tools
- python314Packages.ip2location
- python314Packages.libsast
- python314Packages.shelljob

---
### `aarch64-linux`
:x: 1 package failed to build:

- python313Packages.apksigtool
:white_check_mark: 12 packages built:

- mobsf
- python313Packages.google-play-scraper
- python313Packages.http-tools
- python313Packages.ip2location
- python313Packages.libsast
- python313Packages.shelljob
- python314Packages.apksigtool
- python314Packages.google-play-scraper
- python314Packages.http-tools
- python314Packages.ip2location
- python314Packages.libsast
- python314Packages.shelljob

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 3 packages failed to build:

- mobsf
- python313Packages.apksigtool
- python314Packages.shelljob
:white_check_mark: 10 packages built:

- python313Packages.google-play-scraper
- python313Packages.http-tools
- python313Packages.ip2location
- python313Packages.libsast
- python313Packages.shelljob
- python314Packages.apksigtool
- python314Packages.google-play-scraper
- python314Packages.http-tools
- python314Packages.ip2location
- python314Packages.libsast
