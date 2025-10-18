From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toml11: only build tests when they're enabled & use system `doctest`/`nlohmann_json`
Date: Sat, 18 Oct 2025 20:12:35 +0000
Message-ID: <450200.r3353757494@nixpkgs.nixlore.dev>
In-Reply-To: <450200@nixpkgs.nixlore.dev>
References: <450200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450200#pullrequestreview-3353757494
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think we can afford to merge this into master. Rebuilds are <200 and only nixosTest.simple is touched

Reviewed-by: Scrumplex <Scrumplex@users.noreply.github.com>
