From: "aljazerzen" <aljazerzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.05] zensical: 0.0.43 -> 0.0.51
Date: Mon, 03 Aug 2026 07:06:53 +0000
Message-ID: <546393.c5163329740@nixpkgs.nixlore.dev>
In-Reply-To: <546393@nixpkgs.nixlore.dev>
References: <546393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546393#issuecomment-5163329740
X-GitHub-Login: aljazerzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I'm not associated with zensical, I'm just a maintainer of the nixpkgs package. The nixpkgs backport policy should have precedence over my opinion.

That said, it does look like zensical [did ship way more bug fixes than added a new features](https://github.com/zensical/zensical/releases), so the probability of a change to user-observed behavior is low.

@Atemu, make the final call
