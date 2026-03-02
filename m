From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Incus
Date: Mon, 02 Mar 2026 14:54:08 +0000
Message-ID: <493849.c3984886396@nixpkgs.nixlore.dev>
In-Reply-To: <493849@nixpkgs.nixlore.dev>
References: <493849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493849#issuecomment-3984886396
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix has now landed in `nixos-unstable`, so you should be able to use `Incus` there. In general, it usually takes anywhere from a few hours up to a couple of days for a commit merged into master to reach the `*-unstable` channels, depending on how quickly Hydra can produce a successful build for that channel.
