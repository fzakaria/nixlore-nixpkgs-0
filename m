From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: update pnpm.fetchDeps hash
Date: Tue, 29 Jul 2025 13:01:53 +0000
Message-ID: <426407.c3132439363@nixpkgs.nixlore.dev>
In-Reply-To: <426407@nixpkgs.nixlore.dev>
References: <426407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426407#issuecomment-3132439363
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it doesn't work. Probably that `patch-shebangs.sh` PR introduced 2 bugs and only 1 was fixed. More info at https://github.com/NixOS/nixpkgs/issues/426636
