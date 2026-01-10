From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: 0.100 -> 0.101
Date: Sat, 10 Jan 2026 22:51:07 +0000
Message-ID: <469560.c3733644573@nixpkgs.nixlore.dev>
In-Reply-To: <469560@nixpkgs.nixlore.dev>
References: <469560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469560#issuecomment-3733644573
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, I'd like to keep old versions around.

In nixpkgs we don't want to keep them around forever because eventually the package rots away when not being updated. I would suggest to drop it with the 0.102 release.
