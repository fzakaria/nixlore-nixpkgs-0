From: "petertriho" <petertriho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_superhtml_0.6.2_=E2=86=92_0.7.0?=
Date: Fri, 07 Aug 2026 11:31:00 +0000
Message-ID: <550101.c5216496056@nixpkgs.nixlore.dev>
In-Reply-To: <550101@nixpkgs.nixlore.dev>
References: <550101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550101#issuecomment-5216496056
X-GitHub-Login: petertriho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried packaging superhtml 0.7.0 as while but had issues with the superhtml requiring (?) zig 0.17.0-dev. I wanted to avoid adding zig 0.17.0-dev. I'm not sure if there were other issues but I think this was the only main one. Open to suggestions for this.

Looks like @aaronjheng https://github.com/NixOS/nixpkgs/pull/533245 tried as well but closed it (maybe for the same reason)
