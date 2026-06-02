From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: cursor theme is not passed through to steam
Date: Tue, 02 Jun 2026 17:36:29 +0000
Message-ID: <437281.c4605263285@nixpkgs.nixlore.dev>
In-Reply-To: <437281@nixpkgs.nixlore.dev>
References: <437281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437281#issuecomment-4605263285
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround: `ln -sf /run/current-system/sw/share/icons/default ~/.local/share/icons/default`
