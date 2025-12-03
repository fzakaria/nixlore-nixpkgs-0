From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/waydroid: waydroid fails to start on latest nixpkgs unstable
Date: Wed, 03 Dec 2025 12:04:59 +0000
Message-ID: <459520.c3606539279@nixpkgs.nixlore.dev>
In-Reply-To: <459520@nixpkgs.nixlore.dev>
References: <459520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459520#issuecomment-3606539279
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are many upstream issues so I thought we don't need to do anything. Your PR works for me, thanks! ~~I still can't start waydroid gui though but that's not related.~~ I disable GPU in prop then enable it and it suddenly works. :))
