From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: boost187 -> boost189
Date: Fri, 06 Feb 2026 06:29:48 +0000
Message-ID: <460515.c3858287254@nixpkgs.nixlore.dev>
In-Reply-To: <460515@nixpkgs.nixlore.dev>
References: <460515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460515#issuecomment-3858287254
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also broke `nixd` (upstream report: https://github.com/nix-community/nixd/issues/732). Proposed the possible fix as:
- https://github.com/NixOS/nixpkgs/pull/487541
