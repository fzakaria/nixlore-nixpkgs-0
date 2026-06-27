From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authelia: Use fetcherVersion=4 to fix broken darwin build
Date: Sat, 27 Jun 2026 11:32:49 +0000
Message-ID: <535997.c4817175375@nixpkgs.nixlore.dev>
In-Reply-To: <535997@nixpkgs.nixlore.dev>
References: <535997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535997#issuecomment-4817175375
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simply using `fetcherVersion=4` does not resolve the problem.
Will check again once #522655 reaches master.
