From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: 1.30.1 -> 1.30.2
Date: Sat, 23 May 2026 07:47:17 +0000
Message-ID: <523220.c4524668953@nixpkgs.nixlore.dev>
In-Reply-To: <523220@nixpkgs.nixlore.dev>
References: <523220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523220#issuecomment-4524668953
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd backport this as F5 says in their advisory that `1.0.0 - 1.30.1` is affected. Likely there is another vector there. I opened a PR (https://github.com/NixOS/nixpkgs/pull/523267)
