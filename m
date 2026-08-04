From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hyprland
Date: Tue, 04 Aug 2026 23:11:07 +0000
Message-ID: <549201.c5185620666@nixpkgs.nixlore.dev>
In-Reply-To: <549201@nixpkgs.nixlore.dev>
References: <549201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549201#issuecomment-5185620666
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if simple dependency relax would be a sufficient fix for now. Anyway I submitted the PR to ease testing.

It is indeed sufficient. I'll drop the version requirement.

hyprwm/hyprland@91f29f2
