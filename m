From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 26.5.7 -> 26.6.1
Date: Thu, 04 Jun 2026 19:50:49 +0000
Message-ID: <507842.c4625579079@nixpkgs.nixlore.dev>
In-Reply-To: <507842@nixpkgs.nixlore.dev>
References: <507842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507842#issuecomment-4625579079
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As keycloak notes 

> In minor or patch releases, Keycloak will only introduce breaking changes to fix bugs.

There are now multiple security fixes in 26.6.1, 26.6.2, 26.6.3 and we have no source build. So I strongly vote to backport this to 25.11
