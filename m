From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: fix optional-dependencies.all
Date: Sat, 08 Aug 2026 12:10:14 +0000
Message-ID: <544749.r4888776013@nixpkgs.nixlore.dev>
In-Reply-To: <544749@nixpkgs.nixlore.dev>
References: <544749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544749#pullrequestreview-4888776013
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`NIXPKGS_ALLOW_UNFREE=1 nix-build -A open-webui.tests` passes now.

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
