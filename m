From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gzdoom: add missing cmakeFlags for darwin; use cmakeBool in cmakeFlags
Date: Sun, 05 Apr 2026 08:09:55 +0000
Message-ID: <506172.c4188505382@nixpkgs.nixlore.dev>
In-Reply-To: <506172@nixpkgs.nixlore.dev>
References: <506172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506172#issuecomment-4188505382
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the upstream uzdoom's sound doesn't work. It seems like a global trouble, probably caused by loading (or playing) ogg files
