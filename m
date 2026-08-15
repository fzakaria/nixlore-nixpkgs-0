From: "willshuttleworth" <willshuttleworth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulletty: 0.2.2 -> 0.3.0
Date: Sat, 15 Aug 2026 14:27:42 +0000
Message-ID: <552508.c5302667973@nixpkgs.nixlore.dev>
In-Reply-To: <552508@nixpkgs.nixlore.dev>
References: <552508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552508#issuecomment-5302667973
X-GitHub-Login: willshuttleworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, I added `__darwinAllowLocalNetworking = true;` since that allows us to preserve all of upstream's tests, lets see if that works.
