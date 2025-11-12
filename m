From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd bootloop bug which could brick some devices
Date: Wed, 12 Nov 2025 20:51:49 +0000
Message-ID: <455398.c3523878592@nixpkgs.nixlore.dev>
In-Reply-To: <455398@nixpkgs.nixlore.dev>
References: <455398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455398#issuecomment-3523878592
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, there's no actionable work here, other than waiting for [#453713](https://github.com/NixOS/nixpkgs/pull/453713) to trickle through the channels (for which https://nixpk.gs/pr-tracker.html?pr=453713 can be used). Closing.

The nixpk.gs tracker link always returns a 504 error for me, so I'm trying to find out if this fix already made it to `nixos-unstable`. Judging from https://github.com/NixOS/nixpkgs/commits/nixos-unstable/?author=ElvishJerricco, I don't see it there yet, so I think the fix isn't in `nixos-unstable` yet?
