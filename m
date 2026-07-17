From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: support aarch64-linux
Date: Fri, 17 Jul 2026 09:43:49 +0000
Message-ID: <542427.r4721434206@nixpkgs.nixlore.dev>
In-Reply-To: <542427@nixpkgs.nixlore.dev>
References: <542427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542427#pullrequestreview-4721434206
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GUI opens (I tested it by building the binary on an aarch64-linux machine and using `ssh -Y` from an x86_64-linux machine to forwards the X11 session, I don't have a graphical session on aarch64-linux).

Diff seems good, please rebase.
