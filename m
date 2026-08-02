From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim-classic: init at 8.3.0
Date: Sun, 02 Aug 2026 09:28:23 +0000
Message-ID: <530282.c5156855872@nixpkgs.nixlore.dev>
In-Reply-To: <530282@nixpkgs.nixlore.dev>
References: <530282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530282#issuecomment-5156855872
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I ported this myself in my own infra repo: https://codeberg.org/cve/lambda/src/branch/main/pkgs/vim-classic/default.nix

Not to say that my implementation is better, but I think if we are able to create a package for that in just a single source file with 30 lines, then maybe this PR should wind down its scope?
Also, please feel free to take over my own port of this if you happen to like it.
