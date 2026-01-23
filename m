From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .devcontainer: change nixfmt-rfc-style to nixfmt
Date: Fri, 23 Jan 2026 23:07:17 +0000
Message-ID: <483193.r3700067661@nixpkgs.nixlore.dev>
In-Reply-To: <483193@nixpkgs.nixlore.dev>
References: <483193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483193#pullrequestreview-3700067661
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The `nixfmt` package now refers to the new RFC style in all supported Nixpkgs versions (25.11 and 26.05-unstable). 25.05 support was dropped roughly a month ago in #476384

On that basis, I agree. This is good to go, thanks!

(FYI for topics like this, you can ping the @NixOS/nix-formatting team rather than individuals)

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
