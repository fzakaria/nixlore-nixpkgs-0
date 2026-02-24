From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix some pkgsCross.ghcjs packages
Date: Tue, 24 Feb 2026 09:29:15 +0000
Message-ID: <491593.c3950319400@nixpkgs.nixlore.dev>
In-Reply-To: <491593@nixpkgs.nixlore.dev>
References: <491593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491593#issuecomment-3950319400
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

haskell-updates should be fine. We already have some mass rebuilds, I believe - and we're still a bit away from actually bumping stackage and building that branch again (see #491740).
