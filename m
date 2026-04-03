From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: add section on renaming packages
Date: Fri, 03 Apr 2026 18:56:57 +0000
Message-ID: <506335.c4184765716@nixpkgs.nixlore.dev>
In-Reply-To: <506335@nixpkgs.nixlore.dev>
References: <506335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506335#issuecomment-4184765716
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this even compatible with maintainers/scripts/remove-old-aliases.py?

Yes. That script never runs on release branches and the docs only change in the regard of adding compatibility aliases to the latest release branch.
