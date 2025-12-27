From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] mpv: fix sandbox-related versionCheck breakage on darwin
Date: Sat, 27 Dec 2025 15:22:27 +0000
Message-ID: <474394.c3694040655@nixpkgs.nixlore.dev>
In-Reply-To: <474394@nixpkgs.nixlore.dev>
References: <474394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474394#issuecomment-3694040655
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could create a PR to move it to `pkgs/by-name`.

That would be wonderful. It's likely in `pkgs/applications` because it was added to nixpkgs before `by-name` even existed.
