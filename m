From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dedupe-pylbfgs: fix tests
Date: Thu, 14 May 2026 21:55:18 +0000
Message-ID: <519894.c4455049699@nixpkgs.nixlore.dev>
In-Reply-To: <519894@nixpkgs.nixlore.dev>
References: <519894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519894#issuecomment-4455049699
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@daniel-fahey gotcha; for some reason I thought `fetchpatch`/`fetchpatch2` were only preferred for patches that had already been merged upstream. Just to confirm, you're saying you prefer it even in this case where the upstream patch hasn't been merged yet?
