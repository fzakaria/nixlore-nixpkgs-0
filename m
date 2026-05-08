From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] botan3: 3.11.1 -> 3.12.0; haskellPackages.botan-low: 0.1.0.0 -> 0.2.0.1; haskellPackages.botan-bindings: 0.2.0.0 -> 0.3.0.0
Date: Fri, 08 May 2026 18:06:52 +0000
Message-ID: <518140.c4408771727@nixpkgs.nixlore.dev>
In-Reply-To: <518140@nixpkgs.nixlore.dev>
References: <518140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518140#issuecomment-4408771727
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be better idea to then actually merge this in the meantime waiting for full hackage update? https://github.com/NixOS/nixpkgs/pull/517819
or is adding an overlay to configuration-common.nix the best way if we only want to update botan-bindings and botan-low?
