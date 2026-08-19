From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.nixfmt: drop
Date: Wed, 19 Aug 2026 07:03:30 +0000
Message-ID: <554040.c5338682380@nixpkgs.nixlore.dev>
In-Reply-To: <554040@nixpkgs.nixlore.dev>
References: <554040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554040#issuecomment-5338682380
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It'd be great if any haskell core maintainers could steer me in the right direction for how they want a generated-from-hackage package to be dropped.

You'd have to finish #441204 or convince me to do it ;)

Put differently: There is currently no way to remove a package from `haskellPackages` entirely.
