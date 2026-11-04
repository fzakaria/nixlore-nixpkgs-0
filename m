From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.apscheduler: fix test failure
Date: Wed, 04 Nov 2026 06:06:39 +0000
Message-ID: <582020.r5763985174@nixpkgs.nixlore.dev>
In-Reply-To: <582020@nixpkgs.nixlore.dev>
References: <582020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582020#pullrequestreview-5763985174
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems like this was caused by 0ee4d0bbd4b1a6bed1665b58238ff0d3f818b9f0 (I ran `git bisect`) but I don't know a better fix either.

Reviewed-by: dotlambda <dotlambda@users.noreply.github.com>
