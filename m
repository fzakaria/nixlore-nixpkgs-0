From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/toxvpn: run as non-root, nixos/tests/toxvpn: init
Date: Sun, 01 Nov 2026 07:02:06 +0000
Message-ID: <555867.c6554726204@nixpkgs.nixlore.dev>
In-Reply-To: <555867@nixpkgs.nixlore.dev>
References: <555867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555867#issuecomment-6554726204
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/581289 fixes a new issue (not present in this PR, `getExec` now tries to run `toxvpn-git`) and also bumps the bootstrap json
