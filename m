From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qxmledit: fix build by adding qmakeFlags
Date: Sat, 03 Oct 2026 15:34:30 +0000
Message-ID: <569554.c5970626522@nixpkgs.nixlore.dev>
In-Reply-To: <569554@nixpkgs.nixlore.dev>
References: <569554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569554#issuecomment-5970626522
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would a compile flag like `-std=c++17` or `-std=gnu++17 perhaps work instead?
