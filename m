From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Surrealdb: surrealdb is vulnerable to unauthorized data exposure via live query subscriptions
Date: Thu, 18 Dec 2025 10:13:58 +0000
Message-ID: <471955.c3669518523@nixpkgs.nixlore.dev>
In-Reply-To: <471955@nixpkgs.nixlore.dev>
References: <471955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471955#issuecomment-3669518523
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed on unstable and 25.11 with #442247.

@sikmir @happysalada @siriobalmelli Can we backport the upgrades from 2.3.2 up to at least 2.3.8 on 25.05?
