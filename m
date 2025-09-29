From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] humanshell: init at 1.0.0
Date: Mon, 29 Sep 2025 13:27:24 +0000
Message-ID: <447172.c3346955933@nixpkgs.nixlore.dev>
In-Reply-To: <447172@nixpkgs.nixlore.dev>
References: <447172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447172#issuecomment-3346955933
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Please, (re)read the contributing docs on local title conventions (they're the same for PRs and commits). Here, the title should have format "PACKAGE: init at VERSION".
2. (not Nixpkgs-specific, nor is blocking here, just a note for the future) Never (!) in your forks commit to master, make a separate branch instead. Your fork's master should only follow the upstream's one.

May `git rebase` be with you
