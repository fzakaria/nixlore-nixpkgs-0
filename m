From: "anntnzrb" <anntnzrb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yashiki: 0.14.0 -> 0.15.2, add Br1ght0ne to maintainers
Date: Fri, 17 Jul 2026 01:58:03 +0000
Message-ID: <541298.r4718819703@nixpkgs.nixlore.dev>
In-Reply-To: <541298@nixpkgs.nixlore.dev>
References: <541298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541298#pullrequestreview-4718819703
X-GitHub-Login: anntnzrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Confirmed the obsolete Info.plist replacement is removed. `nix build --no-link github:NixOS/nixpkgs/eed21873ad308522389e1c4944c0647592ae4fa8#yashiki` succeeds on aarch64-darwin, and CI is green. Thanks for the fix and for volunteering to co-maintain yashiki!

Reviewed-by: anntnzrb <anntnzrb@users.noreply.github.com>
