From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calc: fix usage file generation
Date: Sun, 07 Jun 2026 23:57:40 +0000
Message-ID: <523584.c4644486405@nixpkgs.nixlore.dev>
In-Reply-To: <523584@nixpkgs.nixlore.dev>
References: <523584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523584#issuecomment-4644486405
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. `calc help usage` shows intelligible output now. No lingering issues that I can see.

If patching the makefile was required to accomplish that, maybe that part should be raised upstream?
