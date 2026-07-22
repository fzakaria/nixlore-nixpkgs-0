From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] rustfs: init at 1.0.0-beta.9
Date: Wed, 22 Jul 2026 14:46:34 +0000
Message-ID: <544449.c5047638478@nixpkgs.nixlore.dev>
In-Reply-To: <544449@nixpkgs.nixlore.dev>
References: <544449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544449#issuecomment-5047638478
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rustfs currenly needs a rustc version not available on nixos 26.05.
Also the version is tagged beta, I think only after the first stable release it could be included in 26.05.

cc @RadxaYuntian
