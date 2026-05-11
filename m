From: "Amodio" <Amodio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] labar: init at 1.6.0
Date: Mon, 11 May 2026 16:00:23 +0000
Message-ID: <511988.c4422402469@nixpkgs.nixlore.dev>
In-Reply-To: <511988@nixpkgs.nixlore.dev>
References: <511988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511988#issuecomment-4422402469
X-GitHub-Login: Amodio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Welcome to Nixpkgs! Thanks for working on this.
> 
> Your code looks good for the most part; I've left you just one small comment. However, I am a bit concerned that this package might not meet the requirements for inclusion outlined in [pkgs/README.md](https://github.com/NixOS/Nixpkgs/tree/master/pkgs/README.md) --- specifically, it says that the project should be mature, likely to be long-lasting, and have a realistic chance at being used by other people. At this point I'm not sure that can be confidently said.
> 
> Do you think that this could be better suited for the [Nix User Repository](https://github.com/nix-community/NUR) for the time being? Alternatively, because you control the upstream repository, you could include a flake.nix file to make installation easier.

Hello,
Thanks for your feedback.
Since Nixpkgs does not accept new projects directly and NUR requires a second repository, I'll drop my PR.
