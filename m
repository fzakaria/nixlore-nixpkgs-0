From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Sat, 26 Jul 2025 19:50:30 +0000
Message-ID: <426875.c3122913801@nixpkgs.nixlore.dev>
In-Reply-To: <426875@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#issuecomment-3122913801
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nix-formatting I'm currently having the problem that after `nix-shell -p treefmt` I'm still not passing the CI although the command doesn't change anything:
https://github.com/user-attachments/assets/485ba400-f536-4ba1-a69e-165b89a5e620

I pushed the last formatting changes with `git push --force-with-lease`.
I'm a bit out of ideas what I could do. May I ask if you have any suggestions what I could try next? (I also tried `nix fmt`).
