From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] runc: fix cross-compilation
Date: Fri, 12 Sep 2025 15:27:08 +0000
Message-ID: <442372.r3217257857@nixpkgs.nixlore.dev>
In-Reply-To: <442372@nixpkgs.nixlore.dev>
References: <442372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442372#pullrequestreview-3217257857
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`SHELL=${stdenv.shell}` seems to be required on my machine. Anyway, the changes look good.

Reviewed-by: wegank <wegank@users.noreply.github.com>
