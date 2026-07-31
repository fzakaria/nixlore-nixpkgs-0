From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.18.0 -> 8.21.0
Date: Fri, 31 Jul 2026 17:05:20 +0000
Message-ID: <547821.r4830636168@nixpkgs.nixlore.dev>
In-Reply-To: <547821@nixpkgs.nixlore.dev>
References: <547821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547821#pullrequestreview-4830636168
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and runs on aarch64-linux, we will need to introduce separate `gn` version on stable to backport it, similarly to https://github.com/NixOS/nixpkgs/pull/419048.

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
