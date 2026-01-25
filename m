From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hx: init at 0.4.2
Date: Sun, 25 Jan 2026 16:45:11 +0000
Message-ID: <483671.r3704061455@nixpkgs.nixlore.dev>
In-Reply-To: <483671@nixpkgs.nixlore.dev>
References: <483671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483671#pullrequestreview-3704061455
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If you, the contributor of the package, do not have nix installed to test and use this package, why should it be included in Nixpkgs?

Given that `hx` has a single github star, it most likely does not meet our requirements for inclusion into nixpkgs: https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package

especially since rust packages are quite expensive to build. for that reason, i cannot recommend that this package be merged into Nixpkgs.
