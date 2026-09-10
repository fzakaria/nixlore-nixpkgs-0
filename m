From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.diffutils: fix musl test failures
Date: Thu, 10 Sep 2026 17:56:25 +0000
Message-ID: <515159.c5623100391@nixpkgs.nixlore.dev>
In-Reply-To: <515159@nixpkgs.nixlore.dev>
References: <515159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515159#issuecomment-5623100391
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build -A pkgsMusl.diffutils
and pkgsStatic.diffutils in this tree
