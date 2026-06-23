From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nezha-theme-admin: 2.0.4 -> 2.2.4
Date: Tue, 23 Jun 2026 13:55:02 +0000
Message-ID: <533627.c4779979512@nixpkgs.nixlore.dev>
In-Reply-To: <533627@nixpkgs.nixlore.dev>
References: <533627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533627#issuecomment-4779979512
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By “directly regenerating,” I meant regenerating on top of the existing lockfile without deleting it first.

So we should just delete it and regenerate it, instead of using the brittle script to rewrite the upstream lockfile?
