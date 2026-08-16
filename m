From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cm-rgb: drop
Date: Sun, 16 Aug 2026 00:36:09 +0000
Message-ID: <527533.r4945042930@nixpkgs.nixlore.dev>
In-Reply-To: <527533@nixpkgs.nixlore.dev>
References: <527533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527533#pullrequestreview-4945042930
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Rebased. Confirmed CLI and GUI are broken on master and 26.05, too. I cannot confirm that `cm-rgb-monitor` is broken because I don't have a Wraith Prism RGB fan. It's not obviously broken based on the source code; if it were I'd backport.

Reviewed-by: mdaniels5757 <mdaniels5757@users.noreply.github.com>
