From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencode: 1.2.27 -> 1.3.0
Date: Mon, 23 Mar 2026 20:42:48 +0000
Message-ID: <502491.c4113586377@nixpkgs.nixlore.dev>
In-Reply-To: <502491@nixpkgs.nixlore.dev>
References: <502491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502491#issuecomment-4113586377
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering `x86_64-darwin` is now a deprecated system. I think, it's best to just mark it broken.
Made it a discrete commit that can be directly reversed if necessary. Let me know if this is good (or not).
