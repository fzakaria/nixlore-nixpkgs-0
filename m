From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix pkgsStatic on aarch64-darwin
Date: Sat, 31 Jan 2026 19:06:57 +0000
Message-ID: <484571.c3829085044@nixpkgs.nixlore.dev>
In-Reply-To: <484571@nixpkgs.nixlore.dev>
References: <484571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484571#issuecomment-3829085044
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we should really try to continue in this direction.

Fair enough, but how? 
Are you saying we should instead backport the terminfo patch and unconditionally enable the target prefix?
