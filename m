From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Wed, 27 Aug 2025 14:58:27 +0000
Message-ID: <426875.c3228562480@nixpkgs.nixlore.dev>
In-Reply-To: <426875@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#issuecomment-3228562480
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What. Why did it got closed?

Looks like it was closed as part of you pushing? Maybe you force-pushed a history that had no diff against `master`?

IIRC, GitHub usually closes PRs when the branch is deleted or has no diff with the base branch. And until the branch returns to a state where it has changes not in the base branch, it can't be re-opened either.
