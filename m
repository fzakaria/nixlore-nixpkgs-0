From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] gnupg: 2.4.8 -> 2.4.9, update freepg patches
Date: Sun, 11 Jan 2026 10:54:28 +0000
Message-ID: <475065.c3734397264@nixpkgs.nixlore.dev>
In-Reply-To: <475065@nixpkgs.nixlore.dev>
References: <475065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475065#issuecomment-3734397264
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: I'm trying to go down the autoreconfHook route to see if I can make this work with patches on `configure.ac` instead ... maybe

We probably don't want to do that: see 79f1b8d8882decd8b78788098319f0d48f304acc.  I'm looking into fixing the patch.
