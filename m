From: "mserajnik" <mserajnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_latest.tuxedo-drivers: build failure
Date: Mon, 02 Nov 2026 22:17:40 +0000
Message-ID: <576266.c6589874019@nixpkgs.nixlore.dev>
In-Reply-To: <576266@nixpkgs.nixlore.dev>
References: <576266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576266#issuecomment-6589874019
X-GitHub-Login: mserajnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbrandl 

There is already a PR open with the patches applied that make it work with the old version: https://github.com/NixOS/nixpkgs/pull/578782
~~I will update it to bump the version instead tomorrow when I find the time.~~
__Edit__: Found some time today still, so I updated it already.

I will also tag it for backporting once it got merged, so 26.05 should get the fix too.
