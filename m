From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: add settings lock file to AppArmor profile
Date: Fri, 13 Nov 2026 07:52:03 +0000
Message-ID: <587388.r5887796485@nixpkgs.nixlore.dev>
In-Reply-To: <587388@nixpkgs.nixlore.dev>
References: <587388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587388#pullrequestreview-5887796485
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux, this works well.

The failing Eval / compare timed out in a git fetch (exceeded the maximum execution time of 5m0s); all evals and builds passed, so a re-run should clear it.

Reviewed-by: savyajha <savyajha@users.noreply.github.com>
