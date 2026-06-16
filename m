From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.5.0 -> 18.12.0
Date: Tue, 16 Jun 2026 00:34:36 +0000
Message-ID: <527809.c4713741481@nixpkgs.nixlore.dev>
In-Reply-To: <527809@nixpkgs.nixlore.dev>
References: <527809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527809#issuecomment-4713741481
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TomaSajt Thank you for the suggestion! I think the approach with `rustPlatform.cargoSetupHook` is better, so I applied your suggestion on the latest commit.
