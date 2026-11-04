From: "DontBlameMe99" <DontBlameMe99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: 0.1.6 -> 0.1.7
Date: Wed, 04 Nov 2026 16:56:31 +0000
Message-ID: <583211.c6636667891@nixpkgs.nixlore.dev>
In-Reply-To: <583211@nixpkgs.nixlore.dev>
References: <583211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583211#issuecomment-6636667891
X-GitHub-Login: DontBlameMe99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for running `nixpkgs-review`. I marked aarch64-linux as built in the checklist. This change only touches the version and the two fixed-output hashes, and 0.1.6 built on aarch64-darwin, so darwin risk is low even with the `nixpkgs-review-gha` breakage.
