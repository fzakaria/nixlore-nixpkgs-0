From: "MATE-linux" <MATE-linux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] extera-next: init at unstable-2026-07-17
Date: Sun, 19 Jul 2026 17:16:14 +0000
Message-ID: <543540.c5016653687@nixpkgs.nixlore.dev>
In-Reply-To: <543540@nixpkgs.nixlore.dev>
References: <543540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543540#issuecomment-5016653687
X-GitHub-Login: MATE-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thunze Thanks for the review! I've updated the PR description to follow the template more closely. I also added `strictDeps = true;` and `__structuredAttrs = true;` to the package expression as required by `nixpkgs-vet`. Please let me know if anything else needs to be adjusted.
