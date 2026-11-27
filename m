From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: remove discontinued package
Date: Fri, 27 Nov 2026 14:25:52 +0000
Message-ID: <530186.c7220772878@nixpkgs.nixlore.dev>
In-Reply-To: <530186@nixpkgs.nixlore.dev>
References: <530186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530186#issuecomment-7220772878
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads up. If dotnet 9 is EOL I'll need to reconsider whether https://github.com/MattSturgeon/nma-nix is worth maintaining and/or linking in warnings.

Since opening this PR, new alternatives have also emerged (e.g. [amethyst](https://github.com/ChrisDKN/Amethyst-Mod-Manager)), and vortex has got a lot closer to linux support (there is a [vortex-nix](https://github.com/crowquillx/vortex-nix) flake and a [nixpkgs PR](https://github.com/NixOS/nixpkgs/pull/491344)), so I'll update the linked alternatives when rebasing.
