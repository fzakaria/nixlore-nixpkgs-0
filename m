From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove empty with lib.maintainers and lib.maintainers
Date: Mon, 28 Jul 2025 11:31:25 +0000
Message-ID: <428974.c3126800587@nixpkgs.nixlore.dev>
In-Reply-To: <428974@nixpkgs.nixlore.dev>
References: <428974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428974#issuecomment-3126800587
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> perhaps future contributors might unintentionally revert to the old form, possibly triggering never-ending repetitive PRs to re‑standardize.

I support standardization, we just need to agree on format. Actually with lib.maintainers [ ]; pattern reduce diff when someone become maintainer, and also more natural
