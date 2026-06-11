From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [25.11] atlantis: 0.37.1 -> 0.44.0
Date: Thu, 11 Jun 2026 19:09:47 +0000
Message-ID: <530818.c4684047860@nixpkgs.nixlore.dev>
In-Reply-To: <530818@nixpkgs.nixlore.dev>
References: <530818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530818#issuecomment-4684047860
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AiyionPrime to keep the derivation pure we [set the date](https://github.com/tebriel/nixpkgs/blob/9a79f6220b2b3c487da88ccb1f7143271127f9a4/pkgs/by-name/at/atlantis/package.nix#L21) to that value. It was there before I started maintaining but I've seen it in other packages as well.
