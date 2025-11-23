From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotenv-linter: 3.3.0 -> 4.0.0
Date: Sun, 23 Nov 2025 17:01:51 +0000
Message-ID: <463683.c3568154597@nixpkgs.nixlore.dev>
In-Reply-To: <463683@nixpkgs.nixlore.dev>
References: <463683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463683#issuecomment-3568154597
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for contributing this! Unfortunately, it's actually a duplicate of #453320, which was merged and is now present in `nixpkgs-unstable` and `nixos-unstable`. We can't backport to the release branch because the changes aren't backwards compatible.
