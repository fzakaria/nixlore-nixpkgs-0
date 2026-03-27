From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: 8.0.3 -> 8.0.5
Date: Fri, 27 Mar 2026 14:39:18 +0000
Message-ID: <504115.c4143095254@nixpkgs.nixlore.dev>
In-Reply-To: <504115@nixpkgs.nixlore.dev>
References: <504115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504115#issuecomment-4143095254
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I additionally ran nixpkgs-review-gha, and besides x86_64-darwin (which tries to rebuild firefox) all built fine: https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/23650760489

I also built locally with doCheck enabled: 2082/2082 tests passed

This should be good to merge.
