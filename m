From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-manager: Disable the dependency on autovt@tty1 rather than masking it
Date: Sun, 03 Aug 2025 17:44:45 +0000
Message-ID: <429845.c3148596564@nixpkgs.nixlore.dev>
In-Reply-To: <429845@nixpkgs.nixlore.dev>
References: <429845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429845#issuecomment-3148596564
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you, confirming this fixed my usecase 👍🏽 

https://gitlab.com/fazzi/nixohess/-/blob/main/modules/services/getty-tty1.nix
