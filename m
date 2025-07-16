From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/php: drop unused `moreutils` dependency
Date: Wed, 16 Jul 2025 15:25:46 +0000
Message-ID: <425760.c3079139682@nixpkgs.nixlore.dev>
In-Reply-To: <425760@nixpkgs.nixlore.dev>
References: <425760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425760#issuecomment-3079139682
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's just in building the shell -- pass `--no-shell` to avoid it. Not relevant in this case.

Merging this PR won't resolve https://github.com/NixOS/nixpkgs/issues/424426. ~Suggest you~ I edited that out.
