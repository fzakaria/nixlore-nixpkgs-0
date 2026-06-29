From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: drop x86_64-darwin from supported systems
Date: Mon, 29 Jun 2026 14:33:03 +0000
Message-ID: <536674.c4833720208@nixpkgs.nixlore.dev>
In-Reply-To: <536674@nixpkgs.nixlore.dev>
References: <536674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536674#issuecomment-4833720208
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This was already done on `staging-next` [...] Not sure I understand the purpose.

Same purpose as https://github.com/NixOS/nixpkgs/pull/493096; I just missed that it'd been done already.

I do remember following that PR at the time, I just couldn't find it when looking for it today...
I looked at master's revision of the file, without checking staging or staging-next's. My bad.

> Doing it here will break Hydra in the interim.

I don't understand how it'd break hydra (but then, I barely understand hydra). Thanks for confirming either way.
