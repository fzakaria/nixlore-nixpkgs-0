From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty: Requiring confirmation to leave fresh terminal
Date: Tue, 02 Sep 2025 03:27:28 +0000
Message-ID: <439385.c3243664595@nixpkgs.nixlore.dev>
In-Reply-To: <439385@nixpkgs.nixlore.dev>
References: <439385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439385#issuecomment-3243664595
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Take a look at `pkgs.kitty.shell_integration`. If you use home-manager they apparently have some shell integration stuff that uses this.
