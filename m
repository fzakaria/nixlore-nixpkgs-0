From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Thu, 18 Jun 2026 23:15:18 +0000
Message-ID: <531887.c4746903790@nixpkgs.nixlore.dev>
In-Reply-To: <531887@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#issuecomment-4746903790
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reviewed logs for `aarch64-linux`, seems the gha worker just OOM'd and killed the process. It's safe to ignore but running a another one in the background.
