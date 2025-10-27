From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.kaleido: 0.2.1 -> 1.1.0
Date: Mon, 27 Oct 2025 15:32:57 +0000
Message-ID: <455432.c3451923929@nixpkgs.nixlore.dev>
In-Reply-To: <455432@nixpkgs.nixlore.dev>
References: <455432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455432#issuecomment-3451923929
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if the drvs for the playwright drivers

https://github.com/NixOS/nixpkgs/blob/7a4ca294421375340af642fa6e5367c5a99d9819/pkgs/development/web/playwright/driver.nix#L215-L218

https://github.com/NixOS/nixpkgs/blob/7a4ca294421375340af642fa6e5367c5a99d9819/pkgs/development/web/playwright/chromium-headless-shell.nix#L28-L37

https://github.com/NixOS/nixpkgs/blob/7a4ca294421375340af642fa6e5367c5a99d9819/pkgs/development/web/playwright/chromium-headless-shell.nix#L64-L73

might be helpful to take a look at.
