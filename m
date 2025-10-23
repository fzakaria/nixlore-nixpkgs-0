From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Thu, 23 Oct 2025 22:29:11 +0000
Message-ID: <432957.c3439492432@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#issuecomment-3439492432
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Requesting changes for:
> 
> 1. The questions I have about `pname`, `version`, and `name`.

I think that is addressed by https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2457597814

> 2. The situation with `derivationArgs` priority and overlap.

I can't find that discussion thread 👀 

> Beyond that, it would be so much easier to ✅ this PR with tests.

I agree, having tests in place (ideally separately and before this PR) would make this much easier to review.
