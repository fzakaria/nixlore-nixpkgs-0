From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] runc: fix cross-compilation
Date: Fri, 12 Sep 2025 15:19:55 +0000
Message-ID: <442372.r3217226662@nixpkgs.nixlore.dev>
In-Reply-To: <442372@nixpkgs.nixlore.dev>
References: <442372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442372#pullrequestreview-3217226662
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. The derivation also compiles, when SHELL is not set in makeFlags.

Reviewed-by: ck3d <ck3d@users.noreply.github.com>
