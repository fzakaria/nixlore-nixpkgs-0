From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ly: v1.1.x fails to launch with error `etc/ly/setup.sh doesn't exist`
Date: Sat, 20 Jun 2026 02:42:52 +0000
Message-ID: <438679.c4756095285@nixpkgs.nixlore.dev>
In-Reply-To: <438679@nixpkgs.nixlore.dev>
References: <438679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438679#issuecomment-4756095285
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `setup_cmd` can be set in `config.ini`

that's what we do in [finix](https://github.com/finix-community/finix/blob/f118868229317e9d98d4e3dd55fe63f6115f0e4e/modules/services/ly/default.nix#L69) and it works well 👍
