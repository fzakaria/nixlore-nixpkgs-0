From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Mon, 11 Aug 2025 15:25:44 +0000
Message-ID: <426875.c3175356968@nixpkgs.nixlore.dev>
In-Reply-To: <426875@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#issuecomment-3175356968
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The maintainer suggested I change the branch to master, and I verified that it worked (by changing that line to say master by default).

I'd say it's fine to set it to `master`.
But what do others think about this?

Hm... maybe we can let the user set the version on their own and give it the default value `master`?
