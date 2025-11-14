From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4j-sniffer: drop
Date: Fri, 14 Nov 2025 07:24:04 +0000
Message-ID: <460712.c3531275649@nixpkgs.nixlore.dev>
In-Reply-To: <460712@nixpkgs.nixlore.dev>
References: <460712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460712#issuecomment-3531275649
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff I see you packaged this in https://github.com/NixOS/nixpkgs/pull/151169 on its own, not as a dependency of anything. Since the log4j thing is mostly over, I think (?) and https://github.com/NixOS/nixpkgs/pull/151169#issuecomment-997201895 mentions an alternative scanner that does the same and much more - would you say this package is *unused* by now?

It seems like upstream activity is only auto-update activity by a bot for years.
