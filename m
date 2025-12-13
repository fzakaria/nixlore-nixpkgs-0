From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: 2025.11.0 -> 2025.12.0
Date: Sat, 13 Dec 2025 21:09:41 +0000
Message-ID: <469995.c3649815368@nixpkgs.nixlore.dev>
In-Reply-To: <469995@nixpkgs.nixlore.dev>
References: <469995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469995#issuecomment-3649815368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 Do you have an idea how to stop the NixOS test from failing with

That seems to be broken https://github.com/bitwarden/clients/issues/17409#issuecomment-3553457288

but they seem to have reverted it already https://github.com/EpicStuff/vaultwarden-clients/commit/a73ce58b56bb2cd14f15c9c4ee2daa8b00f2fa6e
