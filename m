From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.mkDerivation: prepare for structuredAttrs
Date: Sun, 03 May 2026 10:40:45 +0000
Message-ID: <502579.r4216185561@nixpkgs.nixlore.dev>
In-Reply-To: <502579@nixpkgs.nixlore.dev>
References: <502579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502579#pullrequestreview-4216185561
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just commenting on the first commit. I can follow your reasoning for flags to the builder, but not for dependencies or other arguments. These other changes, that I commented on, just make the diff (and the code!) noisier, imho.
