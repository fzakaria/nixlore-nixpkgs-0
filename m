From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/freshrss: add api.enable option
Date: Mon, 03 Nov 2025 11:59:28 +0000
Message-ID: <458075.c3480168233@nixpkgs.nixlore.dev>
In-Reply-To: <458075@nixpkgs.nixlore.dev>
References: <458075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458075#issuecomment-3480168233
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also needed a few nginx rules: https://github.com/Mic92/dotfiles/blob/e512458a37bac89b0dc536d6d07d3a6ea1815319/machines/eve/modules/freshrss/default.nix#L72

to make it compatible with my android app (https://github.com/Mic92/dotfiles/tree/e512458a37bac89b0dc536d6d07d3a6ea1815319/machines/eve/modules/freshrss)
