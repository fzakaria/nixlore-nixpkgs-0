From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: fix darwin build
Date: Wed, 03 Sep 2025 22:51:08 +0000
Message-ID: <439995.c3251051551@nixpkgs.nixlore.dev>
In-Reply-To: <439995@nixpkgs.nixlore.dev>
References: <439995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439995#issuecomment-3251051551
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ramalama is broken because lm-eval is broken. Fix here: https://github.com/NixOS/nixpkgs/pull/439354
