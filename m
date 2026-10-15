From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starfox64recomp: fix building with gcc16
Date: Thu, 15 Oct 2026 18:04:30 +0000
Message-ID: <553200.c6198872224@nixpkgs.nixlore.dev>
In-Reply-To: <553200@nixpkgs.nixlore.dev>
References: <553200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553200#issuecomment-6198872224
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~It should "just work" though? With fetch submodules set to true it will use `fetchgit` instead of `fetchzip`.~~

EDIT: disreguard that, i missed the "removed" bit
