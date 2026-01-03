From: "not-my-profile" <not-my-profile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cgit: add gitHttpBackend options
Date: Sat, 03 Jan 2026 13:27:51 +0000
Message-ID: <475112.c3707055906@nixpkgs.nixlore.dev>
In-Reply-To: <475112@nixpkgs.nixlore.dev>
References: <475112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475112#issuecomment-3707055906
X-GitHub-Login: not-my-profile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assertions added. I thought about adding tests for them but I guess this would require specialisations and then testing that `nixos-rebuild build` fails? I couldn't find any example of that in `nixos/tests`.
