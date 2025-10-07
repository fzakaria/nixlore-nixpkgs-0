From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic-greeter: Flashing underscore, fails to load login screen after recent update
Date: Tue, 07 Oct 2025 10:30:41 +0000
Message-ID: <448617.c3376278213@nixpkgs.nixlore.dev>
In-Reply-To: <448617@nixpkgs.nixlore.dev>
References: <448617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448617#issuecomment-3376278213
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The weird thing is this isn't fully reproducible even _with_ flakes; it's literally the same hardware (minus the drive) and basically the same config (minus the fstab changes), and one works, one doesn't. I'll maybe see if I can find some old piece of ewaste I can use to boot and further test the old drive. Maybe it _was_ actually a drive failure all along and I'm overreacting; certainly it remains a possibility. But SMART data from a couple months prior to the 'failure' showed it at over 98% writes remaining.

Were you able to determine what changes resulted in the reproducing the issue most consistently?
