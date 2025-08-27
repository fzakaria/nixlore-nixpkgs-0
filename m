From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotdl: 4.2.11 -> 4.4.1
Date: Wed, 27 Aug 2025 00:26:01 +0000
Message-ID: <431653.r3157761242@nixpkgs.nixlore.dev>
In-Reply-To: <431653@nixpkgs.nixlore.dev>
References: <431653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431653#pullrequestreview-3157761242
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Would be nice to use `writableTmpDirAsHomeHook` instead of `preCheck`.
