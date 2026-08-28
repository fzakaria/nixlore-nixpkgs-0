From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sd-card.nix: `systemd.services.expand-root-partition.script` might fail
Date: Fri, 28 Aug 2026 21:26:18 +0000
Message-ID: <554294.c5457932676@nixpkgs.nixlore.dev>
In-Reply-To: <554294@nixpkgs.nixlore.dev>
References: <554294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554294#issuecomment-5457932676
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with the same error on a Raspberry Pi 4b (ever since https://github.com/NixOS/nixpkgs/pull/390183), had to manually expand.
