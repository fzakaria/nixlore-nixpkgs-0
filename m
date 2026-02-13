From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages package set removal
Date: Fri, 13 Feb 2026 01:46:56 +0000
Message-ID: <489959.c3894366338@nixpkgs.nixlore.dev>
In-Reply-To: <489959@nixpkgs.nixlore.dev>
References: <489959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489959#issuecomment-3894366338
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pyrox0 any interest in migrating those 2 coc packages like you did the rest? Otherwise we can just probably drop them. Looks like `coc-go` hasn't been updated in 2 years and the package-lock isn't supported by our `buildNpmPackage`. `coc-tsserver` doesn't even have a lock file in repo.. which is always annoying. 

nope, because of the mentioned issues. feel free to drop them.
