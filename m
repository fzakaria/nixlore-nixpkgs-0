From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] make lean4 the canonical lean
Date: Sat, 24 Oct 2026 15:15:21 +0000
Message-ID: <575317.rc4367542222@nixpkgs.nixlore.dev>
In-Reply-To: <575317.rc4361917721@nixpkgs.nixlore.dev>
References: <575317@nixpkgs.nixlore.dev> <575317.rc4361917721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575317#discussion_r4367542222
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -117,6 +117,9 @@
>  - `gotosocial` has been updated to 0.22.0. This release contains a very long database migration, which should not be cancelled or interrupted under any circumstances.
>   -  Postgres users: Following the migration, if you encounter slowdown on Postgres specifically (ie., timing out while loading timelines) you may need to run some manual database maintenance steps. Please check https://docs.gotosocial.org/en/stable/admin/database_maintenance/#postgres.
>  
> +- `lean` now refers to Lean 4 instead of Lean 3.
> +  Lean 3 is unmaintained and no longer available here.

done
