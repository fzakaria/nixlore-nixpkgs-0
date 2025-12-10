From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: do not set server_host by default
Date: Wed, 10 Dec 2025 23:39:51 +0000
Message-ID: <469704.c3639387140@nixpkgs.nixlore.dev>
In-Reply-To: <469704@nixpkgs.nixlore.dev>
References: <469704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469704#issuecomment-3639387140
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if it goes away I think it might be simple enough to patch it back in if we want it. I'm not sure why they'd remove it from core, it shouldn't break anything. That might just be that they don't support core and therefore don't care.
