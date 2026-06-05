From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: reenable Hydra build
Date: Fri, 05 Jun 2026 20:30:52 +0000
Message-ID: <528135.c4635287111@nixpkgs.nixlore.dev>
In-Reply-To: <528135@nixpkgs.nixlore.dev>
References: <528135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528135#issuecomment-4635287111
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@midischwarz12 interesting, that wasn't my read on the situation, but I may be mistaken. If my nix-index PR does get merged then yeah, let's close this. But I'd rather keep this open til then. I didn't read any of the messages in this thread as being strongly _against_ removing `hydraPlatforms = [ ]` from packages like this (seemed more neutral/informational), so I'd rather keep this option open in case the nix-index PR doesn't get merged.
