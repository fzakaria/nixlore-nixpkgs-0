From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: use append-only reporter for pnpm output
Date: Thu, 20 Aug 2026 17:52:26 +0000
Message-ID: <554021.c5359668923@nixpkgs.nixlore.dev>
In-Reply-To: <554021@nixpkgs.nixlore.dev>
References: <554021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554021#issuecomment-5359668923
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Scrumplex can we enforce that with the setup hook in nixpkgs?

See https://github.com/NixOS/nixpkgs/pull/554756

I need to test if this works across all our supported pnpm versions though!
