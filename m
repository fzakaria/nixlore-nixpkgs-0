From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/php: drop unused `moreutils` dependency
Date: Wed, 16 Jul 2025 16:25:13 +0000
Message-ID: <425760.c3079367776@nixpkgs.nixlore.dev>
In-Reply-To: <425760@nixpkgs.nixlore.dev>
References: <425760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425760#issuecomment-3079367776
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's right, the package is still broken. But for me it was a broken dependency for php build support (buildComposerProject) so that should work now :)
