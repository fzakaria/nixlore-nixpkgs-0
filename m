From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: awscli2
Date: Sat, 09 May 2026 07:11:03 +0000
Message-ID: <517670.c4411824666@nixpkgs.nixlore.dev>
In-Reply-To: <517670@nixpkgs.nixlore.dev>
References: <517670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517670#issuecomment-4411824666
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy jmespath is different in master / staging

https://github.com/NixOS/nixpkgs/blob/staging/pkgs/development/python-modules/jmespath/default.nix#L12
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/jmespath/default.nix#L11
