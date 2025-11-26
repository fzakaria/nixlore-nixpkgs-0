From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaultwarden: requires updated KDF config
Date: Wed, 26 Nov 2025 05:03:05 +0000
Message-ID: <465151.c3579145183@nixpkgs.nixlore.dev>
In-Reply-To: <465151@nixpkgs.nixlore.dev>
References: <465151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465151#issuecomment-3579145183
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know that that fixes the problem. I tried building from their latest commit (only bumped `vaultwarden`, not `vaultwarden.webvault`) and still see the error. Building latest git `vaultwarden.webvault` produces buildtime errors, so I didn't try with that.
