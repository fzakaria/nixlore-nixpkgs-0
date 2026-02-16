From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lychee: 0.22.0 -> 0.23.0
Date: Mon, 16 Feb 2026 19:41:25 +0000
Message-ID: <490484.c3910262777@nixpkgs.nixlore.dev>
In-Reply-To: <490484@nixpkgs.nixlore.dev>
References: <490484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490484#issuecomment-3910262777
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, do these errors mean that I also need `cacert` and `SSL_CERT_FILE` somewhere in pkgs/build-support/testers/test/default.nix?

Sorry, I'm not sure. It seems that these are runtime dependencies.
