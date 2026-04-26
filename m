From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: better meta.position for writeTextFile, writeShellApplication, concatTextFile
Date: Sun, 26 Apr 2026 08:35:42 +0000
Message-ID: <505092.c4321637188@nixpkgs.nixlore.dev>
In-Reply-To: <505092@nixpkgs.nixlore.dev>
References: <505092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505092#issuecomment-4321637188
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR #510557 linked above seems good enough to cover the cases that I originally intend to fix with this PR. While there may be edge cases where this PR and that PR behave differently, the behavior in current nixpkgs seems to be good enough to render this PR unnecessary. I am closing.
