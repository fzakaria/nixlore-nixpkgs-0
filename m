From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libucontext: 1.3.2 -> 1.3.3
Date: Fri, 24 Oct 2025 17:39:28 +0000
Message-ID: <454635.r3378063271@nixpkgs.nixlore.dev>
In-Reply-To: <454635@nixpkgs.nixlore.dev>
References: <454635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454635#pullrequestreview-3378063271
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

After fixing the unrelated doctest build failure, `pkgsStatic.lixPackageSets.git.lix` builds and works. `pkgsMusl.gccgo` eval failure is pre-existing.

Reviewed-by: alois31 <alois31@users.noreply.github.com>
