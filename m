From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github: Add release-26.05 CI config
Date: Sun, 24 May 2026 14:52:22 +0000
Message-ID: <523610.c4529068205@nixpkgs.nixlore.dev>
In-Reply-To: <523610@nixpkgs.nixlore.dev>
References: <523610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523610#issuecomment-4529068205
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was it intentional to remove the `backport release-25.11` label? We usually backport all changes to labeler configs to keep CI-stuff in-sync across branches. That's why the label gets auto-added.
