From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {redis,valkey}: drop unused lua input
Date: Mon, 05 Oct 2026 21:35:34 +0000
Message-ID: <570626.c6003443627@nixpkgs.nixlore.dev>
In-Reply-To: <570626@nixpkgs.nixlore.dev>
References: <570626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570626#issuecomment-6003443627
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shouldn't we instead link system deps ? do their vendored deps have anything special or it's just convenience for them ? we have  linenoise in tree as well as other libs I suspect.
