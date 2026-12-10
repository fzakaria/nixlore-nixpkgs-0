From: "PatrickShaw" <PatrickShaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright-chromium: init at 156.0.8078.4
Date: Thu, 10 Dec 2026 10:25:25 +0000
Message-ID: <572572.c7582880288@nixpkgs.nixlore.dev>
In-Reply-To: <572572@nixpkgs.nixlore.dev>
References: <572572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572572#issuecomment-7582880288
X-GitHub-Login: PatrickShaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210102525.E56dBjR1JgzOPw9hgaqsehkLi9Rp5jiP1P0XCRwZKlY@z>

> currently this has zero maintainers lol

Fair point. I've added myself as a necessity (although if someone wants to fully own the package outright i'll happily let them do so). 

@kalekseev You are the maintainer of playwright-driver I believe based on what I saw in [driver.nix](https://github.com/NixOS/nixpkgs/blob/nixos-26.11/pkgs/development/web/playwright/driver.nix#L75). Would you be okay with being on the list?

I've got `++ playwright-driver.meta.maintainers` on the maintainers list so you are already technically on there.
