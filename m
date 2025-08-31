From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove packages with ehmry as upstream maintainer
Date: Sun, 31 Aug 2025 15:15:46 +0000
Message-ID: <438880.c3240215711@nixpkgs.nixlore.dev>
In-Reply-To: <438880@nixpkgs.nixlore.dev>
References: <438880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438880#issuecomment-3240215711
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The git tags been have shifted for these packages to break the `src` FODs.

You mean, you intentionally broke historic Nixpkgs checkouts? Cool...

In any case, source not available is *certainly* a reason to drop the package. Please add the aliases and fix the release notes.
