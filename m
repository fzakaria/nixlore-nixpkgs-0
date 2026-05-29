From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] biff: rename to bttf, init at 0.1.4
Date: Fri, 29 May 2026 10:56:46 +0000
Message-ID: <525261.r4388844069@nixpkgs.nixlore.dev>
In-Reply-To: <525261@nixpkgs.nixlore.dev>
References: <525261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525261#pullrequestreview-4388844069
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Small fix in case you want to go through with the current PR.

As it's just renaming the package, wouldn't be better to just set an alias? in order to keep same derivation, maintainers.

What does @kpbaks (maintainer of biff) think? 

See the following discourse treads:
https://discourse.nixos.org/t/renaming-a-package-in-nixpkgs-repository/67047
https://discourse.nixos.org/t/nixpkgs-how-to-deal-with-renamed-packages/63402
