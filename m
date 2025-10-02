From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.agda2hs: 1.3-unstable-2025-07-25 -> 1.4
Date: Thu, 02 Oct 2025 09:48:29 +0000
Message-ID: <447929.c3360208313@nixpkgs.nixlore.dev>
In-Reply-To: <447929@nixpkgs.nixlore.dev>
References: <447929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447929#issuecomment-3360208313
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that https://github.com/NixOS/nixpkgs/pull/445213 already updates agda2hs to 1.4 as part of the regular process and removes the override. However, these Haskell updates seem to take ages to get into master these days, so maybe already bumping the override is worth it?

Haskell maintainers, any thoughts?

(Otherwise, LGTM.)
