From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] actions for staging branchoff: release-notes 26.05 init and periodic-merge
Date: Fri, 14 Nov 2025 11:34:42 +0000
Message-ID: <461526.c3532319223@nixpkgs.nixlore.dev>
In-Reply-To: <461526@nixpkgs.nixlore.dev>
References: <461526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461526#issuecomment-3532319223
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But we need to add to .github/labeler-no-sync.yml, so that changes to CI stuff are backported to both stable branches.

but we don't need to do this now, right? `.github/labeler-no-sync.yml` only mentions `release-25.05` now, so we can add `release-25.11` at branch-off? 

I think this one is good to merge.
