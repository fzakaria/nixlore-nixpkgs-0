From: "three" <three@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: karakeep
Date: Tue, 07 Jul 2026 13:47:32 +0000
Message-ID: <539235.c4904511685@nixpkgs.nixlore.dev>
In-Reply-To: <539235@nixpkgs.nixlore.dev>
References: <539235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539235#issuecomment-4904511685
X-GitHub-Login: three
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a branch with the pnpm upgrade (still testing, no promises it works). Karakeep's main branch is on pnpm 11 but the official release is still on pnpm 9. Once they release I can work on a PR to upgrade.

https://github.com/NixOS/nixpkgs/compare/master...three:nixpkgs:karakeep-save-space
