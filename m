From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: install only the host OS's optional dependencies
Date: Mon, 16 Nov 2026 07:51:46 +0000
Message-ID: <587973.c6910622207@nixpkgs.nixlore.dev>
In-Reply-To: <587973@nixpkgs.nixlore.dev>
References: <587973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587973#issuecomment-6910622207
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can rewrite it by `bun pm fetch` and `bun install --offline`.

Let me rewrite it.
