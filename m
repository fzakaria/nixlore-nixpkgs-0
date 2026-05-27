From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.asyncua: 1.1.8 -> 2.0
Date: Wed, 27 May 2026 18:06:09 +0000
Message-ID: <524914.c4557262218@nixpkgs.nixlore.dev>
In-Reply-To: <524914@nixpkgs.nixlore.dev>
References: <524914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524914#issuecomment-4557262218
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's some tests not passing on `darwin`, testing if `__darwinAllowLocalNetworking = true;` fixes it, otherwise I'll disable them
