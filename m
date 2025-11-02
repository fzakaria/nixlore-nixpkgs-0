From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: 0-unstable-2025-10-28 -> 0-unstable-2025-10-31
Date: Sun, 02 Nov 2025 09:21:29 +0000
Message-ID: <457361.c3477736643@nixpkgs.nixlore.dev>
In-Reply-To: <457361@nixpkgs.nixlore.dev>
References: <457361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457361#issuecomment-3477736643
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The surface attack is large and not really different than any other browser and it will be complex to cherry-pick patches, so yes the upgrades should be backported to stable.

To be honest given the notice they put in their README currently I'm not sure if it is really well suited to be already present in nixpkgs.

> Ladybird is in a pre-alpha state, and only suitable for use by developers
