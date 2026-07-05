From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python314Packages.paste: clean up dependencies, add patch to replace pkg_resources; python314Packages.pyld: 1.0.5 -> 2.0.4; mediagoblin: migrate to pyproject = true, fix dependencies
Date: Sun, 05 Jul 2026 17:14:30 +0000
Message-ID: <538703.c4886866254@nixpkgs.nixlore.dev>
In-Reply-To: <538703@nixpkgs.nixlore.dev>
References: <538703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538703#issuecomment-4886866254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we really want to keep it alive here?

I maintain mediagoblin and the C3D2 is actively using that. I know that you don't want to, but I want to.


see https://todo.sr.ht/~mediagoblin/mediagoblin/61 and https://todo.sr.ht/~mediagoblin/mediagoblin/73

> I definitely won't approve this PR until the patch is based on an upstream PR. 

https://github.com/pasteorg/paste/pull/108
