From: "fkokosinski" <fkokosinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tibia-launcher: init at 15.11.34ee73
Date: Sun, 07 Sep 2025 18:43:11 +0000
Message-ID: <440972.c3263965608@nixpkgs.nixlore.dev>
In-Reply-To: <440972@nixpkgs.nixlore.dev>
References: <440972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440972#issuecomment-3263965608
X-GitHub-Login: fkokosinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You'll have to modify the package definition that you have now to properly use `mkDerivation` so the the module properly outputs the derivation that `nixpkgs-vet` is expecting.
> 
> Resolves #407208

On it. Thanks for the tip :)
