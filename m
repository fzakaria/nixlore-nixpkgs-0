From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: cleanup, fix on aarch64-linux and darwin
Date: Tue, 26 May 2026 21:33:38 +0000
Message-ID: <524173.c4549150276@nixpkgs.nixlore.dev>
In-Reply-To: <524173@nixpkgs.nixlore.dev>
References: <524173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524173#issuecomment-4549150276
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very strange, I can't reproduce it on cortex... If you take out the exclusion for the meshing test does it build on hydra?
