From: "SJ-Fang23" <SJ-Fang23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpsoffice-cn: Cannot connect to Internet properly
Date: Mon, 22 Dec 2025 02:00:12 +0000
Message-ID: <471899.c3680002516@nixpkgs.nixlore.dev>
In-Reply-To: <471899@nixpkgs.nixlore.dev>
References: <471899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471899#issuecomment-3680002516
X-GitHub-Login: SJ-Fang23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@SJ-Fang23](https://github.com/SJ-Fang23) [@duwenba](https://github.com/duwenba), can you try `NIXPKGS_ALLOW_UNFREE=1 nix run github:chillcicada/nixpkgs/fix/wpsoffice-cn#wpsoffice-cn --impure`

Yes, this works for me, thank you!
