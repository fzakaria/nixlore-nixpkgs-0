From: "Thomasdezeeuw" <Thomasdezeeuw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: Handle dbus errors
Date: Thu, 18 Jun 2026 10:54:57 +0000
Message-ID: <528308.r4524216943@nixpkgs.nixlore.dev>
In-Reply-To: <528308@nixpkgs.nixlore.dev>
References: <528308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528308#pullrequestreview-4524216943
X-GitHub-Login: Thomasdezeeuw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also wonder why your systemd-logind seems to be crashing.

Me too. I manually upgrade & rebuild (roughly) every day and it works fine. So I can't reproduce the problem easily, I hope this pr will help with at least surfacing whatever error is hit.
