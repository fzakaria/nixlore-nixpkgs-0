From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsTargetTarget` is empty
Date: Wed, 17 Sep 2025 21:37:21 +0000
Message-ID: <443784.c3304639309@nixpkgs.nixlore.dev>
In-Reply-To: <443784@nixpkgs.nixlore.dev>
References: <443784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443784#issuecomment-3304639309
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I misunderstood. `target-target` can still be cross-compiled. Derivation-`system` is not modeled by this.
