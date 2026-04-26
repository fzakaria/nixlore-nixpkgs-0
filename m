From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocis: apply patch to fix broken kopano tarball, migrate to fetcherVersion = 3
Date: Sun, 26 Apr 2026 13:27:18 +0000
Message-ID: <513204.c4322129034@nixpkgs.nixlore.dev>
In-Reply-To: <513204@nixpkgs.nixlore.dev>
References: <513204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513204#issuecomment-4322129034
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replying to @qweered in https://github.com/NixOS/nixpkgs/pull/513215#issuecomment-4322073566

> Thank you for force push, I was quiet busy yesterday. LGTM, lets merge #513204 and its ready to go

As this patch changes the behavior of the application slightly, I wasn't quite confident in merging this without approval from the maintainer. Alternatively, we can mark this package as broken in https://github.com/NixOS/nixpkgs/pull/513215 to expedite the merge over there and fix this up later.
