From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Dedup bcachefs filesystems before unlocking
Date: Mon, 28 Jul 2025 21:12:25 +0000
Message-ID: <429126.c3129904290@nixpkgs.nixlore.dev>
In-Reply-To: <429126@nixpkgs.nixlore.dev>
References: <429126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429126#issuecomment-3129904290
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this wording is the clearest, because there is a `clevis` way to unlock a filesystem, so this note can be mistaken by some to mean that their clevis setups will also ask for a password, but I don't have any better ideas how to describe this without overloading a reader with all the caveats
