From: "PadowYT2" <PadowYT2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Tue, 18 Aug 2026 17:12:23 +0000
Message-ID: <456521.c5331584696@nixpkgs.nixlore.dev>
In-Reply-To: <456521@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#issuecomment-5331584696
X-GitHub-Login: PadowYT2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, great to see this. I look forward to trying it

Thanks for a thorough review of the PR. I will try to solve/explain most of the things you commented on (been kinda a while since massive nix changes for me).

> Currently CI is failing due to the manual adjustments:
> NOTE: If your build passes locally and you see this message in CI, you probably need a rebase.

I'm unsure what to do, as everything has been done properly, with builds (nixpkgs-review) passing and GetPsyched has left his comment saying the [redirects are fine](https://github.com/NixOS/nixpkgs/pull/456521#pullrequestreview-4491240132). So I guess the note attached is what should be followed?
