From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opera: init at 121.0.5600.50
Date: Wed, 03 Sep 2025 09:20:18 +0000
Message-ID: <439788.c3248420734@nixpkgs.nixlore.dev>
In-Reply-To: <439788@nixpkgs.nixlore.dev>
References: <439788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439788#issuecomment-3248420734
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

before I glance at the code: the correct title format for new packages is "PACKAGENAME: init at VERSION" (in both commits and PRs), where PACKAGENAME is Nix attrpath (`pkgs.PACKAGENAME`). Since you're reintroducing it, it can also say "...reinit at..."
