From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] subconverter: init at 0.9.0-unstable-2025-11-08
Date: Mon, 16 Mar 2026 09:11:31 +0000
Message-ID: <472539.c4066168458@nixpkgs.nixlore.dev>
In-Reply-To: <472539@nixpkgs.nixlore.dev>
References: <472539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472539#issuecomment-4066168458
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting, why is `subconverter` marked as broken?

I think because of `quickjs-2025-09-13-2`? https://github.com/NixOS/nixpkgs/blob/8c6a01f430e581bb778e3a95b1f2cc519be22adc/pkgs/by-name/qu/quickjs/package.nix#L125-L128
