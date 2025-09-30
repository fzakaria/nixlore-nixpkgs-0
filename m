From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 4.1.0 -> 4.1.1
Date: Tue, 30 Sep 2025 21:52:19 +0000
Message-ID: <447575.c3353917193@nixpkgs.nixlore.dev>
In-Reply-To: <447575@nixpkgs.nixlore.dev>
References: <447575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447575#issuecomment-3353917193
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Opened a PR to mark fzf-fish as broken: https://github.com/NixOS/nixpkgs/pull/447591
- Re-ran and `fish.tests.fishConfig` built successfully.
- mise always fails for me, but it builds in hydra. Not sure what's up here.
