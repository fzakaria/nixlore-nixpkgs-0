From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.eamodio.gitlens: fix build
Date: Wed, 19 Nov 2025 15:16:02 +0000
Message-ID: <462933.c3553280925@nixpkgs.nixlore.dev>
In-Reply-To: <462933@nixpkgs.nixlore.dev>
References: <462933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462933#issuecomment-3553280925
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PlasmaPower It builds fine locally, but it's unstable — it fails about 50% of the time, though it occasionally succeeds.

I've tried different approaches, but none have produced the desired result. In my configuration, I've switched to the precompiled version, which works fine. I suggest the maintainers take a look first, and if this can't be resolved, we can switch to the precompiled version.
