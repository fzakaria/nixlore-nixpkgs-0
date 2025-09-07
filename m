From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard-go: 0.0.20230223 -> 0.0.20250522 and refactorings
Date: Sun, 07 Sep 2025 23:19:21 +0000
Message-ID: <440959.c3264142374@nixpkgs.nixlore.dev>
In-Reply-To: <440959@nixpkgs.nixlore.dev>
References: <440959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440959#issuecomment-3264142374
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the failed linter check: I could run nixfmt over the code, but that makes only sense after #440958 is merged, otherwise it would conflict with that PR.
