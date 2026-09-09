From: "Parry-97" <Parry-97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsloth-desktop: add updateScript, fix runtime gaps; 0.1.804-beta -> 0.1.806-beta
Date: Wed, 09 Sep 2026 19:00:51 +0000
Message-ID: <560589.c5607175178@nixpkgs.nixlore.dev>
In-Reply-To: <560589@nixpkgs.nixlore.dev>
References: <560589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560589#issuecomment-5607175178
X-GitHub-Login: Parry-97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tried the nix package before the AppImage, so it was a fresh `~/.unsloth`.
> 
> In any case, I didn't have to make a fresh one for the AppImage version to work. But yeah, I also tried this PR's build with a fresh one and same issue.

When you can, please provide your `~/.unsloth/studio/logs/install-*.log` file and the list of installed packages in the venv via `~/.unsloth/studio/unsloth_studio/bin/python -m pip list` please. Thanks
