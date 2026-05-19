From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] revert stale review removal
Date: Tue, 19 May 2026 08:22:33 +0000
Message-ID: <521723.c4485805459@nixpkgs.nixlore.dev>
In-Reply-To: <521723@nixpkgs.nixlore.dev>
References: <521723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521723#issuecomment-4485805459
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't take it personally, it's not a value judgement.

Yep, I'm completely fine with reverting. I'm just asking because I'm not very familiar with the procedure.

> Any fix can be based on a re-apply or a rework, as appropriate. No need for conflicts.
> 
> If team re-requests truly are a separate long standing issue, and there are no other issues identified, then we could also consider a re-apply without a fix, which would conflict _if_ a fix was developed without this applied.

Right, in the meantime I'll take my time diagnosing the team re-request problem. Thanks for reverting this to reduce the blast radius.
