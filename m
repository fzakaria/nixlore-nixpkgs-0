From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.05] rustfmt: fix on x86_64-darwin
Date: Sat, 09 Aug 2025 11:18:33 +0000
Message-ID: <427702.c3170633378@nixpkgs.nixlore.dev>
In-Reply-To: <427702@nixpkgs.nixlore.dev>
References: <427702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427702#issuecomment-3170633378
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage Are you saying it's not an issue on unstable, but you don't know why, or are you saying it's unknown what the situation on unstable is?

If the latter, we should probably check first and then backport as usual if both branches are affected.
