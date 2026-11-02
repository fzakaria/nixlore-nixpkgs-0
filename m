From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgt-calc: fix build on latest `uv`
Date: Mon, 02 Nov 2026 10:18:32 +0000
Message-ID: <581986.c6574656754@nixpkgs.nixlore.dev>
In-Reply-To: <581986@nixpkgs.nixlore.dev>
References: <581986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581986#issuecomment-6574656754
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`uv-build` is an annoying build backend (see [A plea not to use uv-build](https://blogs.gentoo.org/mgorny/2026/10/12/a-plea-not-to-use-uv-build/)), I really wish packages wouldn't use it.
