From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.lispy: restore package requirements
Date: Sun, 13 Sep 2026 13:56:38 +0000
Message-ID: <562889.r5190943090@nixpkgs.nixlore.dev>
In-Reply-To: <562889@nixpkgs.nixlore.dev>
References: <562889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562889#pullrequestreview-5190943090
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I believe dependencies should be declared in upstream, either the current one or a new actively-maintained fork.  I am fine with adding them here as a temp workaround.

Ideally, users should be made aware of the fact that lispy is not actively-maintained.

---

cc @marienz

Reviewed-by: jian-lin <jian-lin@users.noreply.github.com>
