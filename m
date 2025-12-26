From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] mpv: fix sandbox-related versionCheck breakage on darwin
Date: Fri, 26 Dec 2025 23:38:47 +0000
Message-ID: <474394.c3693480672@nixpkgs.nixlore.dev>
In-Reply-To: <474394@nixpkgs.nixlore.dev>
References: <474394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474394#issuecomment-3693480672
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason, why mpv is in `pkgs/applications/video`?
I could create a PR to move it to `pkgs/by-name`.
