From: "tom-ricci" <tom-ricci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.goland: Xwayland does not work correctly, works in 25.05
Date: Tue, 13 Jan 2026 21:05:16 +0000
Message-ID: <467636.c3746574804@nixpkgs.nixlore.dev>
In-Reply-To: <467636@nixpkgs.nixlore.dev>
References: <467636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467636#issuecomment-3746574804
X-GitHub-Login: tom-ricci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried it with `nix run github:jys1670/nixpkgs/jetbrains-jdk-env-fix#jetbrains.idea`, and all of my problems (incorrect cursor, incorrect scaling, windows not being placed properly) are fixed!
