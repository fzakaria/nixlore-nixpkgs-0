From: "donteiser" <donteiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GIMP crashes reliably on NixOS 25.11 and latest KDE
Date: Fri, 26 Jun 2026 21:10:06 +0000
Message-ID: <535813.c4813464654@nixpkgs.nixlore.dev>
In-Reply-To: <535813@nixpkgs.nixlore.dev>
References: <535813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535813#issuecomment-4813464654
X-GitHub-Login: donteiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-shell -p gimp
gimp

Works fine as root but not as a non-root user.
