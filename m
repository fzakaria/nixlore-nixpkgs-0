From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Fri, 14 Aug 2026 16:37:44 +0000
Message-ID: <530138.c5295787151@nixpkgs.nixlore.dev>
In-Reply-To: <530138@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#issuecomment-5295787151
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently there is still the same issue as I described [here](https://github.com/NixOS/nixpkgs/pull/530138#issuecomment-4745289292)... `nix-build -A proton-drive-cli` works for me locally and also consistently gives the same hash as is committed in the pr. So I'm confused why `nixpkgs-review` is 'seeing' a different hash.
