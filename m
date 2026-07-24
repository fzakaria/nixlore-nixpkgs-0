From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] silo: init at 2026-06-18T00-00-00Z
Date: Fri, 24 Jul 2026 08:46:57 +0000
Message-ID: <525650.r4771677576@nixpkgs.nixlore.dev>
In-Reply-To: <525650@nixpkgs.nixlore.dev>
References: <525650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525650#pullrequestreview-4771677576
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

>   - Wait for nixpkgs to bump go_1_26 past 1.26.4

@randoneering ~can you target `staging` branch, you can remove this patch, what I can see there golang is >1.26.4~ rebase should be enough

Reviewed-by: lblasc <lblasc@users.noreply.github.com>
