From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imv: apply upstream patch to fix Wayland segfault
Date: Fri, 28 Nov 2025 08:08:27 +0000
Message-ID: <465715.c3588312950@nixpkgs.nixlore.dev>
In-Reply-To: <465715@nixpkgs.nixlore.dev>
References: <465715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465715#issuecomment-3588312950
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the Darwin runner failed while setting up Nix.

I'll go ahead and close this PR, as version [5.0.1](https://git.sr.ht/~exec64/imv/refs/v5.0.1) (which contains the fix) was merged in #465731 a few hours ago.
