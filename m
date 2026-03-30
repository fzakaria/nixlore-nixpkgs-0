From: "oneorseveralcats" <oneorseveralcats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.aria2p (darwin)
Date: Mon, 30 Mar 2026 15:02:45 +0000
Message-ID: <503595.c4155752065@nixpkgs.nixlore.dev>
In-Reply-To: <503595@nixpkgs.nixlore.dev>
References: <503595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503595#issuecomment-4155752065
X-GitHub-Login: oneorseveralcats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ooooh, that makes sense. i think i just assumed that `meta.platforms` was meant to be the list of platforms a package supported, rather than an initial list with a block list applied after.
