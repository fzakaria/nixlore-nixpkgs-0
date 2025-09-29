From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] time: fix build on non-glibc
Date: Mon, 29 Sep 2025 15:44:21 +0000
Message-ID: <447166.c3347738287@nixpkgs.nixlore.dev>
In-Reply-To: <447166@nixpkgs.nixlore.dev>
References: <447166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447166#issuecomment-3347738287
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit worried that some distro will send a musl-incompatible patch upstream.  Can we figure out what the correct GCC 15 fix is, and preempt that?
