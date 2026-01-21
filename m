From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swt: 4.34 -> 4.41
Date: Wed, 21 Jan 2026 06:46:21 +0000
Message-ID: <482179.c3776456346@nixpkgs.nixlore.dev>
In-Reply-To: <482179@nixpkgs.nixlore.dev>
References: <482179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482179#issuecomment-3776456346
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do packages depending on swt work?

Looks like `biglybt` on aarch64-darwin is not building, but I'm not sure if this caused by the `swt` update.
