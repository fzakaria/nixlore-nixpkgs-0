From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: fix x86_64-darwin build
Date: Mon, 22 Jun 2026 19:39:13 +0000
Message-ID: <532997.c4772300898@nixpkgs.nixlore.dev>
In-Reply-To: <532997@nixpkgs.nixlore.dev>
References: <532997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532997#issuecomment-4772300898
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We’re about to remove `x86_64-darwin` support on `staging`; I don’t think it makes sense for us to carry a non‐upstreamed patch for a platform we already announced we’re dropping this release.
