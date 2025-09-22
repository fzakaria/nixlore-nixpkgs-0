From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: use systemd's LoadCredential for secrets
Date: Mon, 22 Sep 2025 16:15:41 +0000
Message-ID: <445260.c3319983531@nixpkgs.nixlore.dev>
In-Reply-To: <445260@nixpkgs.nixlore.dev>
References: <445260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445260#issuecomment-3319983531
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas 
@ibizaman 
What do you think of going this way? Basically the same as what's done here: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/centrifugo.nix
