From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mudlet: 4.17.2 -> 4.19.1
Date: Mon, 27 Oct 2025 08:08:02 +0000
Message-ID: <451846.r3382230248@nixpkgs.nixlore.dev>
In-Reply-To: <451846@nixpkgs.nixlore.dev>
References: <451846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451846#pullrequestreview-3382230248
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It is sad to break Darwin on an otherwise working package, but as I didn't get further after https://github.com/NixOS/nixpkgs/pull/389652#issuecomment-2732297794, and the SparkleUpdater looks to be more stubborn than what I can fix today, it should be fine to merge this PR, and I or someone else can fix Darwin asynchronously.

Reviewed-by: felixalbrigtsen <felixalbrigtsen@users.noreply.github.com>
