From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luau-lsp-proxy: init at 0.1.0
Date: Mon, 11 May 2026 05:05:46 +0000
Message-ID: <480747.r4260856753@nixpkgs.nixlore.dev>
In-Reply-To: <480747@nixpkgs.nixlore.dev>
References: <480747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480747#pullrequestreview-4260856753
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to Nixpkgs! Thanks for working on this.

Your code looks mostly good; I've just left you one small suggestion. However, I'm a bit concerned that this package might not meet the requirements for inclusion specified in [pkgs/README.md](https://github.com/NixOS/Nixpkgs/tree/master/pkgs/README.md) -- specifically, it says that the project should be mature, likely to be long-lasting, and have a realistic chance at being used by other people. At this point I'm not sure that can be confidently said.

Do you think that this could be better suited for the [Nix User Repository](https://github.com/nix-community/NUR) for the time being?
