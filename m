From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: handle missing release version in dependencies
Date: Fri, 02 Jan 2026 19:57:25 +0000
Message-ID: <471661.c3706129980@nixpkgs.nixlore.dev>
In-Reply-To: <471661@nixpkgs.nixlore.dev>
References: <471661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471661#issuecomment-3706129980
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR label says only `1-10` rebuilds. nixpkgs-review says `these 1122 derivations will be built: ...`.
So I guess this PR should be based on staging.
I don't think I can run nixpkgs-review and build 1122 packages on my laptop though...
