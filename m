From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lustrate: init module, for systemd initrd
Date: Sun, 06 Dec 2026 23:27:26 +0000
Message-ID: <509036.c7467023900@nixpkgs.nixlore.dev>
In-Reply-To: <509036@nixpkgs.nixlore.dev>
References: <509036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509036#issuecomment-7467023900
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I'm sad this wasn't merged.. The fact that features like lustrate could be implemented with a handful of lines of code was yet another demonstration of NixOS's superpowers and I'm not sure why we gave that up as the code wasn't harming anyone who wasn't using it and required little to no maintenance.

I would in fact have rather seen nixos-infect and/or nixos-bite moved into nixpkgs rather than see large amounts of code into these script's repo.
