From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.hid-fanatecff: install module through modules_install
Date: Tue, 20 Oct 2026 17:50:35 +0000
Message-ID: <576465.c6297424071@nixpkgs.nixlore.dev>
In-Reply-To: <576465@nixpkgs.nixlore.dev>
References: <576465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576465#issuecomment-6297424071
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added `INSTALL_MOD_STRIP` reduced the size of the hid-fanatec.ko.xz from 318k to 30k.
