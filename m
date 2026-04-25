From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Sat, 25 Apr 2026 20:59:49 +0000
Message-ID: <509697.c4320543242@nixpkgs.nixlore.dev>
In-Reply-To: <509697@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#issuecomment-4320543242
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/330822 I did more of the integration in Nix code, which seems like a prerequisite for e.g.

> * `p.devShells.with-current-env-bash` (runner with `#!/usr/bin/env bash`)

It is a bit different approach though, probably more work.
