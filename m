From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: disable maintenance mode via environment variables
Date: Thu, 28 May 2026 17:22:39 +0000
Message-ID: <525255.c4566577433@nixpkgs.nixlore.dev>
In-Reply-To: <525255@nixpkgs.nixlore.dev>
References: <525255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525255#issuecomment-4566577433
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized that I overlooked the commit message about making `GIT_CONFIG_*` more generic and pushed that in the new commit. Hopefully that kind of insanity in bash is acceptable in nixpkgs :)
