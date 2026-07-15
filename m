From: "hxtmdev" <hxtmdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs/tmux: fix newSession option
Date: Wed, 15 Jul 2026 18:57:40 +0000
Message-ID: <542324.c4984252455@nixpkgs.nixlore.dev>
In-Reply-To: <542324@nixpkgs.nixlore.dev>
References: <542324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542324#issuecomment-4984252455
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I test this on NixOS, `tmux` creates 0 AND 1 and attaches to 1.

(which is what happens with the old `new-session`, the current version, and your PR btw, nothing new)
