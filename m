From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hieroglyphic: remove package
Date: Fri, 25 Jul 2025 20:01:01 +0000
Message-ID: <428414.c3120173541@nixpkgs.nixlore.dev>
In-Reply-To: <428414@nixpkgs.nixlore.dev>
References: <428414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428414#issuecomment-3120173541
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, it is. I'd gladly update it.
The package being out of date is mainly because of this issue not being fixed: https://github.com/FineFindus/Hieroglyphic/issues/40

I know you do not officially support MacOS.

What do you think:
Should we just turn off the MacOS builds or should we try to somehow deal with the conflicting filename issue by deleting one of the two.
