From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-macport: use a different hammer for the `CF_NOESCAPE` bug
Date: Tue, 02 Sep 2025 22:48:30 +0000
Message-ID: <435148.c3247040696@nixpkgs.nixlore.dev>
In-Reply-To: <435148@nixpkgs.nixlore.dev>
References: <435148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435148#issuecomment-3247040696
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Incidentally, I see that nobody has reported that `emacs-macport` currently fails to build on `nixpkgs-unstable` after 5 days. I’m wondering how popular the package is at this point.

@emilazy  my strong assumption is that most of the `emacs-macport` users have temporarily switched to vanilla emacs to have a functional `emacs` `v30` version. They will switch back if there is a `v30` for `emacs-macport`.
