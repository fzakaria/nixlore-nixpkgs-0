From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockpit: add plugin system; cockpit-zfs: init at 1.2.12-2
Date: Sun, 30 Nov 2025 14:20:29 +0000
Message-ID: <465963.c3592593698@nixpkgs.nixlore.dev>
In-Reply-To: <465963@nixpkgs.nixlore.dev>
References: <465963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465963#issuecomment-3592593698
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a good usecase for a plugins option

The plugins propagated inputs are propagated to the cockpit service and the binaries become available.
