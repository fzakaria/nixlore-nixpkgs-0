From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jagex-launcher: init at 0.1.8
Date: Sun, 13 Sep 2026 20:11:09 +0000
Message-ID: <547255.c5655811278@nixpkgs.nixlore.dev>
In-Reply-To: <547255@nixpkgs.nixlore.dev>
References: <547255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547255#issuecomment-5655811278
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is definitely possible to use the Nixpkgs `runelite` package; the main question is figuring out the best "Nixpkgs way" to handle it. I can share this NixOS snippet that another user posted in the official OSRS Discord server, which uses the Nixpkgs version and have some interesting comments: https://gist.github.com/iedame/37504a1a0eef39134702c239d4b53af4
