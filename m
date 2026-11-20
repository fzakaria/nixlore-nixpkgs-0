From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pythonRelaxBuildSystemHook: init
Date: Fri, 20 Nov 2026 12:33:47 +0000
Message-ID: <590048.rc4642476172@nixpkgs.nixlore.dev>
In-Reply-To: <590048.rc4632663357@nixpkgs.nixlore.dev>
References: <590048@nixpkgs.nixlore.dev> <590048.rc4632663357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590048#discussion_r4642476172
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-relax-build-system-hook.py b/pkgs/development/interpreters/python/hooks/python-relax-build-system-hook.py

Yes, using `packaging` should have been the way to go in the first place.
