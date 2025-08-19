From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] find-billy: 1.1.0 -> 1.0.13
Date: Tue, 19 Aug 2025 21:01:11 +0000
Message-ID: <434566.c3202210345@nixpkgs.nixlore.dev>
In-Reply-To: <434566@nixpkgs.nixlore.dev>
References: <434566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434566#issuecomment-3202210345
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how to stop the bot from opening these PRs? this is the second time it tried to downgrade it. it would still like the automatic update PRs :(

To opt out of this completely, add the magic comment `# nixpkgs-update: no auto update` to the package file.
