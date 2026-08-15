From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlos-host-utils: init at 0.1.3
Date: Sat, 15 Aug 2026 06:22:49 +0000
Message-ID: <552654.c5300920739@nixpkgs.nixlore.dev>
In-Reply-To: <552654@nixpkgs.nixlore.dev>
References: <552654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552654#issuecomment-5300920739
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to Nixpkgs! The code itself looks good to me. However, unfortunately this package doesn't yet meet the requirements for inclusion outlined in [pkgs/README.md](https://github.com/NixOS/Nixpkgs/tree/master/pkgs/README.md) --- specifically, it says that the project should be mature, likely to be long-lasting, and have a realistic chance at being used by other people. At this point that can't be confidently said. For this reason I will close this PR for the time being.

However, alternatives exist! For example, you could submit your package to the [Nix User Repository](https://github.com/nix-community/NUR) for the time being. The beauty of Nix is that it's incredibly easy to make and use your own packages; not everything needs to be in Nixpkgs :)

You are of course welcome to reopen this PR or create a new PR once the package has grown more. Hope to see you back here!
