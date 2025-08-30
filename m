From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuspell: build man pages in separate derivation
Date: Sat, 30 Aug 2025 20:15:23 +0000
Message-ID: <437567.c3239520136@nixpkgs.nixlore.dev>
In-Reply-To: <437567@nixpkgs.nixlore.dev>
References: <437567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437567#issuecomment-3239520136
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree this is a bit dirty, but if it actually works it might be quite nice. In fact now I am fantasizing about converting the .doc output and .bin outputs of all haskellPackages into separate derivations. 😆

I mean.. in a way that's exactly what the idea about "componentized builds for haskell packages" was anyway.
