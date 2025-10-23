From: "Kitt3120" <Kitt3120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: 20.2.1 -> 20.2.2
Date: Thu, 23 Oct 2025 19:07:23 +0000
Message-ID: <452449.c3438686604@nixpkgs.nixlore.dev>
In-Reply-To: <452449@nixpkgs.nixlore.dev>
References: <452449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452449#issuecomment-3438686604
X-GitHub-Login: Kitt3120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested it using `NIXPKGS_ALLOW_UNFREE=1 nix run nixpkgs/497ee3c70707fd71b45c37d48ae1d45e79751047#davinci-resolve-studio --impure` and I can start it. Can't test it any further than the dashboard because Davinci currently does not work on my machine in general. (https://github.com/NixOS/nixpkgs/issues/448456). Sadly, this update does not fix my problem.
