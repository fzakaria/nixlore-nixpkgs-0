From: "mochienya" <mochienya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] equibop: 2.1.7 -> 3.1.7
Date: Thu, 20 Nov 2025 03:13:42 +0000
Message-ID: <456790.c3555584281@nixpkgs.nixlore.dev>
In-Reply-To: <456790@nixpkgs.nixlore.dev>
References: <456790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456790#issuecomment-3555584281
X-GitHub-Login: mochienya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same error (with the same hashes) using `nixpkgs-review`, but running
```bash
nix build github:Rexcrazy804/nixpkgs/update-equibop#equibop
```
builds fine. I've [been using equibop on my system](https://github.com/mochienya/nixConfig/blob/5e2c7e91994b9474f7075930f4ed0b5f4ee7d3a4/home.nix#L29-L32) from the fork for the past few days and haven't noticed any issues.
