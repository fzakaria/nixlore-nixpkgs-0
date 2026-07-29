From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt.withConfig: prevent an empty path segment in PATH when `config.runtimeInputs` is empty
Date: Wed, 29 Jul 2026 19:09:37 +0000
Message-ID: <545570.r4812018710@nixpkgs.nixlore.dev>
In-Reply-To: <545570@nixpkgs.nixlore.dev>
References: <545570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545570#pullrequestreview-4812018710
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't love having to do this when _using_ makeWrapper, but thanks for the fix regardless.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
