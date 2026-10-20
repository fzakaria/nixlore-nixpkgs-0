From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.xpad-noone: install module through modules_install
Date: Tue, 20 Oct 2026 17:47:47 +0000
Message-ID: <576469.c6297370717@nixpkgs.nixlore.dev>
In-Reply-To: <576469@nixpkgs.nixlore.dev>
References: <576469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576469#issuecomment-6297370717
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added `INSTALL_MOD_STRIP` which reduces the size of the ko.xz from 128k to 15k.
