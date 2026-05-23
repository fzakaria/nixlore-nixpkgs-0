From: "tmcl" <tmcl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: add setting keepBootedSystemEntry
Date: Sat, 23 May 2026 05:12:27 +0000
Message-ID: <487895.c4524243981@nixpkgs.nixlore.dev>
In-Reply-To: <487895@nixpkgs.nixlore.dev>
References: <487895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487895#issuecomment-4524243981
X-GitHub-Login: tmcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi thanks. I must have missed your previous comment - unfortunately I don't use systemd-boot, and the implementation would be totally independent, but it should be possible in principle as a separate PR.

It is handy and much better than just guessing that one of the last 20 should work. Unfortunately I guess we've missed the boat for nixos-26.05. I wonder if you know how to actually get this commit merged for everyone's benefit.
