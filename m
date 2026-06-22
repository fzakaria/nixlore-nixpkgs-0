From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_8: 8.1.1 -> 8.1.2
Date: Mon, 22 Jun 2026 20:57:24 +0000
Message-ID: <534374.c4772979628@nixpkgs.nixlore.dev>
In-Reply-To: <534374@nixpkgs.nixlore.dev>
References: <534374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534374#issuecomment-4772979628
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, historically this was done on master, will rebase upon staging then.

Please rebase on `git merge-base master staging` instead. That makes it easier to test the builds locally.
