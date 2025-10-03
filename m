From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vita3k: init at 3821
Date: Fri, 03 Oct 2025 11:34:06 +0000
Message-ID: <448144.r3298538835@nixpkgs.nixlore.dev>
In-Reply-To: <448144@nixpkgs.nixlore.dev>
References: <448144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448144#pullrequestreview-3298538835
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a vita3k package in the NUR that builds from source. It used to work, but it doesn't now. https://github.com/nix-community/nur-combined/blob/main/repos/novel2430/pkgs/vita3k/default.nix If you want to try building from source, I'd suggest using that as a base.

Otherwise, I have some stylistic suggestions. Package is working great for me.
