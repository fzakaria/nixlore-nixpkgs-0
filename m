From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mctc-lib: 0.4.2 -> 0.5.0
Date: Thu, 11 Sep 2025 12:07:29 +0000
Message-ID: <441581.c3280268090@nixpkgs.nixlore.dev>
In-Reply-To: <441581@nixpkgs.nixlore.dev>
References: <441581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441581#issuecomment-3280268090
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sheepforce ofborg could build `tblite` (after re-triggering it 3 times). The problem is a flaky test in tblite that is independent of `mctc-lib`.
Should we go ahead and merge this PR?
