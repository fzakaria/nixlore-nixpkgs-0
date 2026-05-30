From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/displayManager: replace ad-hoc type // { check } overrides
Date: Sat, 30 May 2026 16:26:14 +0000
Message-ID: <525738.c4583419340@nixpkgs.nixlore.dev>
In-Reply-To: <525738@nixpkgs.nixlore.dev>
References: <525738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525738#issuecomment-4583419340
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `defaultSession` has used this pattern ever since it was added ~7 years ago: d25365c3c13f2fcc4e5574f01106c061c493e63e (#53843). So probably no one in-particular to ping for review.
