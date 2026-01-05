From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Mon, 05 Jan 2026 14:13:51 +0000
Message-ID: <477149.c3710609616@nixpkgs.nixlore.dev>
In-Reply-To: <477149@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#issuecomment-3710609616
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on the docs!

I had assumed that fixpoint-args support was deliberately undocumented until support was fully backported to all supported versions (currently just 26.05 and 25.11) and had some time to incubate. This prevents confusion when someone reads the unstable docs and assumes that they apply equally to stable Nixpkgs.

I'll defer to @ShamrockLee w.r.t. when we're ready to publicly document fixpoint-args support.
