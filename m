From: "kafu-densha" <kafu-densha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/printing-firefox-remote: init
Date: Fri, 11 Dec 2026 04:57:43 +0000
Message-ID: <600500.c7610377867@nixpkgs.nixlore.dev>
In-Reply-To: <600500@nixpkgs.nixlore.dev>
References: <600500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600500#issuecomment-7610377867
X-GitHub-Login: kafu-densha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600500 --checkout commit --additional-package cups.tests`
Commit: `9208cba9ad5432ae13f4adffb9de9173d8a9c60d`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- cups.tests.cups-pdf

  ✅ 6 tests built:

- cups.tests.pkg-config
- cups.tests.printing-service-notcp
- cups.tests.printing-socket
- cups.tests.printing-service
- cups.tests.printing-socket-notcp
- cups.tests.printing-firefox-remote
