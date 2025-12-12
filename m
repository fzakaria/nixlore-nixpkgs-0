From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.mkDerivation: faster haddockPhase
Date: Fri, 12 Dec 2025 10:43:57 +0000
Message-ID: <462361.c3645948583@nixpkgs.nixlore.dev>
In-Reply-To: <462361@nixpkgs.nixlore.dev>
References: <462361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462361#issuecomment-3645948583
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 10 seconds was for `nix build .#haskellPackages.ihp.doc`
