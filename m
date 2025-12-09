From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n2-as-ninja: init
Date: Tue, 09 Dec 2025 10:59:34 +0000
Message-ID: <448640.c3631607446@nixpkgs.nixlore.dev>
In-Reply-To: <448640@nixpkgs.nixlore.dev>
References: <448640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448640#issuecomment-3631607446
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it actually a drop-in if it doesn't feature ninja's setupHook?

I think this is not meant to be used in place of `ninja` inside of nix / nixpkgs derivations but rather for interactive development.
