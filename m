From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.discid: 1.3.0 -> 1.4.0
Date: Mon, 13 Apr 2026 18:40:08 +0000
Message-ID: <505135.r4101096535@nixpkgs.nixlore.dev>
In-Reply-To: <505135@nixpkgs.nixlore.dev>
References: <505135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505135#pullrequestreview-4101096535
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Upstream changelog looks alright
- Verified that all of `python3{12,13,14}Packages.discid` build on `x86_64-linux` (see the nixpkgs-review result for other platforms)
- Verified that opening `$doc/share/doc/python3.*-discid-1.4.0/html/index.html` in a browser renders a documentation page for all of `python3{12,13,14}Packages.discid` on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
