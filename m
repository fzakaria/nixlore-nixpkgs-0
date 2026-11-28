From: "boogiewoogit" <boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/oauth2-proxy-multi: init
Date: Sat, 28 Nov 2026 08:31:33 +0000
Message-ID: <576051.c7236638983@nixpkgs.nixlore.dev>
In-Reply-To: <576051@nixpkgs.nixlore.dev>
References: <576051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576051#issuecomment-7236638983
X-GitHub-Login: boogiewoogit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice if we could take over the existing module in a backwards-compatible way.

Okay, I'll look into adding the existing module's options in a compatible way.

I have since learned more about the module system and was able to get rid of the "default hacking". I'll work in your other suggestions and update this PR to its current state soon.
