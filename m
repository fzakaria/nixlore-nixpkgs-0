From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimsort: 1.14.1 -> 1.17.1, add twstagg as maintainer, drop patches for upstream env hooks
Date: Sun, 18 Oct 2026 10:37:32 +0000
Message-ID: <574912.c6248835907@nixpkgs.nixlore.dev>
In-Reply-To: <574912@nixpkgs.nixlore.dev>
References: <574912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574912#issuecomment-6248835907
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@twstagg Please do a rebase instead of merging master into this PR (to remove the merge commit). And I would squash the changes to the `rimsort` package into the initial `rimsort: ...` commit, personally.
