From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iwd: do not start at boot when used as NetworkManager backend
Date: Sun, 08 Nov 2026 23:12:31 +0000
Message-ID: <563952.c6728497020@nixpkgs.nixlore.dev>
In-Reply-To: <563952@nixpkgs.nixlore.dev>
References: <563952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563952#issuecomment-6728497020
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to setup a system to test this and on Linux 7.2.15 I cannot reproduce this issue at all, with first boot not logging any errors and network working exactly as expected. Are there other conditions necessary for this to trigger?
