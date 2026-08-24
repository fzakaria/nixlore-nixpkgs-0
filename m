From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/scion: use new json schema and update CLI flags
Date: Mon, 24 Aug 2026 14:28:55 +0000
Message-ID: <555078.c5396663857@nixpkgs.nixlore.dev>
In-Reply-To: <555078@nixpkgs.nixlore.dev>
References: <555078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555078#issuecomment-5396663857
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked in the upstream dev channels why --sciond default is now required, and if it is supposed to be "default", why it is not just working without passing it. They didn't get back to me. So in absence of an explanation, I guess this is good enough since it tracks what they're actually expecting people to do even if it seems nonsensical.
