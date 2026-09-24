From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] [26.05] electron_{41,42,43}: updates, electron_44: init at 44.3.0
Date: Thu, 24 Sep 2026 00:01:47 +0000
Message-ID: <555084.c5804974033@nixpkgs.nixlore.dev>
In-Reply-To: <555084@nixpkgs.nixlore.dev>
References: <555084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555084#issuecomment-5804974033
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm hesitant to merge this until a fix for #556106 is confirmed...

That was already fixed in Electron 44.1.0 (electron/electron#53214) and 43.5.0 (electron/electron#53215). Meanwhile, Electron 44 is needed for backporting Zulip 5.13.1 and newer. Please merge this.
