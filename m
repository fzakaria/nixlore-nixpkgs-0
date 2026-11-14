From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: Apparmor: Allow locking config dir
Date: Sat, 14 Nov 2026 12:02:58 +0000
Message-ID: <582256.r5904246945@nixpkgs.nixlore.dev>
In-Reply-To: <582256@nixpkgs.nixlore.dev>
References: <582256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582256#pullrequestreview-5904246945
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks. Seems to work, i can confirm both the fail and the fix, and the apparmor change makes sense. I don't know enough about transmission to judge whether this is a *complete* fix, but this is ostensibly *a* fix.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
