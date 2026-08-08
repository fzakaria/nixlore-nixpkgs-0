From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.11.18 -> 0.12.1
Date: Sat, 08 Aug 2026 18:58:31 +0000
Message-ID: <550339.c5227623288@nixpkgs.nixlore.dev>
In-Reply-To: <550339@nixpkgs.nixlore.dev>
References: <550339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550339#issuecomment-5227623288
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the PR!
There has been a [new release](https://github.com/readest/readest/releases/tag/v0.12.1), if you want to update to an even newer version in this PR.

Regarding the failing checks, you can run [nixfmt](https://github.com/NixOS/nixfmt) on `pkgs/by-name/re/readest/package.nix` before commiting the changes to fix the linter errors.
