From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splayer: fix runtime packaging with pnpm 10
Date: Mon, 29 Jun 2026 21:07:54 +0000
Message-ID: <536722.r4595385763@nixpkgs.nixlore.dev>
In-Reply-To: <536722@nixpkgs.nixlore.dev>
References: <536722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536722#pullrequestreview-4595385763
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

GUI opens, looks good.

My only concern is the slightly big lock file, but we can't realistically do a lot better and since it's temporary it's fine.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
