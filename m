From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: factorPackages.buildFactorApplication: does not appear to cache the compiler
Date: Tue, 20 Oct 2026 17:29:23 +0000
Message-ID: <576467.c6297008646@nixpkgs.nixlore.dev>
In-Reply-To: <576467@nixpkgs.nixlore.dev>
References: <576467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576467#issuecomment-6297008646
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it’s just the way these comments came out seemed awfully suspicious.

Either way, when you build a Factor application, largely you work in the listener & don’t build it with Nix often so hopefully caching isn’t a huge issue.
