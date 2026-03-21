From: "Shiven0504" <Shiven0504@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: gradle fetchDeps overriding url
Date: Sat, 21 Mar 2026 13:53:18 +0000
Message-ID: <501643.c4103385658@nixpkgs.nixlore.dev>
In-Reply-To: <501643@nixpkgs.nixlore.dev>
References: <501643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501643#issuecomment-4103385658
X-GitHub-Login: Shiven0504
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or you can also replace hashes or add new entries using // if needed. Since it defaults to lib.id so existing packages are unaffected.
