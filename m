From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpod-desktop: 0.6.15 -> 0.22.1
Date: Fri, 08 May 2026 10:26:36 +0000
Message-ID: <517281.c4405681427@nixpkgs.nixlore.dev>
In-Reply-To: <517281@nixpkgs.nixlore.dev>
References: <517281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517281#issuecomment-4405681427
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, nice catch with `stdenv.hostPlatform.rust.rustcTarget`.
