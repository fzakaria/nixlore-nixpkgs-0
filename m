From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.evalModules: make finalModules available like extendModules
Date: Mon, 30 Mar 2026 11:34:29 +0000
Message-ID: <504968.c4154350324@nixpkgs.nixlore.dev>
In-Reply-To: <504968@nixpkgs.nixlore.dev>
References: <504968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504968#issuecomment-4154350324
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NVM I found them

You can get them via type

Edit: but not from inside the module.

reopening, but only adding it to _module.args

Edit: closing again, type is called moduleType in _module.args
