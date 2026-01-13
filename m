From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charybdis: remove
Date: Tue, 13 Jan 2026 13:40:45 +0000
Message-ID: <479674.c3744401067@nixpkgs.nixlore.dev>
In-Reply-To: <479674@nixpkgs.nixlore.dev>
References: <479674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479674#issuecomment-3744401067
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
nixos/modules/module-list.nix
1131:  ./services/networking/charybdis.nix
```
needs to be removed too

Also commit message should be `nixos/charybdis, charibdis: drop`
