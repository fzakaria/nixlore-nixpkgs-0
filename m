From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xonsh: 0.19.9 -> 0.20.0
Date: Sun, 30 Nov 2025 05:19:49 +0000
Message-ID: <466460.c3592207230@nixpkgs.nixlore.dev>
In-Reply-To: <466460@nixpkgs.nixlore.dev>
References: <466460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466460#issuecomment-3592207230
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update contains 2 breaking changes:

- drop support for Python versions below 3.11
- auto-load xontribs after loading RC files

See https://github.com/xonsh/xonsh/releases/tag/0.20.0
