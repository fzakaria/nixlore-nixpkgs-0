From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix on aarch64-darwin (all nix versions probably)
Date: Sun, 04 Jan 2026 21:05:20 +0000
Message-ID: <476794.c3708425159@nixpkgs.nixlore.dev>
In-Reply-To: <476794@nixpkgs.nixlore.dev>
References: <476794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476794#issuecomment-3708425159
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it flaky or consistent? Might be worth trying to kick it a few times and see if we got unlucky. We can try applying that patch to maintenance branches and see if that helps.
