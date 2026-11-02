From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polars: 1.42.1 -> 2.1.0, use mold linker
Date: Mon, 02 Nov 2026 00:26:19 +0000
Message-ID: <581981.c6566157041@nixpkgs.nixlore.dev>
In-Reply-To: <581981@nixpkgs.nixlore.dev>
References: <581981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581981#issuecomment-6566157041
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth thanks a lot, I was looking for a better way to use mold in rustPlatform, that looks perfect!

> Went from 20m to 12-13.
Sounds like a nice improvement after all? Or is that some typo? Since you wrote earlier that you didn't really see any improvements

Anyways, I accidentally closed this PR and Github won't let me reopen, so let's continue in #582022.
