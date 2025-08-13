From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 3.4.4 -> 3.5.0
Date: Wed, 13 Aug 2025 23:36:35 +0000
Message-ID: <428667.c3186185400@nixpkgs.nixlore.dev>
In-Reply-To: <428667@nixpkgs.nixlore.dev>
References: <428667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428667#issuecomment-3186185400
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

18 days is unfortunately pretty reasonable for non-security updates in Nixpkgs.

You can write an update script that's passed to `passthru` and r-ryantm should run it, or you can just continue with manual updates and request a review from me once they're ready.
