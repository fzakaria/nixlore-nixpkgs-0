From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-git-sh: add support for fish
Date: Wed, 15 Oct 2025 00:15:03 +0000
Message-ID: <439958.r3337961024@nixpkgs.nixlore.dev>
In-Reply-To: <439958@nixpkgs.nixlore.dev>
References: <439958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439958#pullrequestreview-3337961024
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we use `lib.getExe` instead of `${fish}/bin/fish`?
