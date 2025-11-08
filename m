From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.click: fix SystemExit(1) when using click.File's stdin support
Date: Sat, 08 Nov 2025 08:33:59 +0000
Message-ID: <459528.c3506154187@nixpkgs.nixlore.dev>
In-Reply-To: <459528@nixpkgs.nixlore.dev>
References: <459528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459528#issuecomment-3506154187
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the amount of rebuilds, you should ask the staging people (i.e. in the staging room on matrix) whether that's OK for staging-next right now. I assume it is not, but I have no idea how far-reaching the consequences of the fix are.
