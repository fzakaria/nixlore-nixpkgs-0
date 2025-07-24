From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira{,-unwrapped,-free}: init at 0.6.7
Date: Thu, 24 Jul 2025 22:41:54 +0000
Message-ID: <426525.c3115220146@nixpkgs.nixlore.dev>
In-Reply-To: <426525@nixpkgs.nixlore.dev>
References: <426525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426525#issuecomment-3115220146
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A desktop file is now added.

`phira-main` and `phira-monitor` are now wrapped so that one can run them directly.

I added the package `phira-free`, which has a pure-color image as background and a free font (Ubuntu regular). The font does not support CJK, so it is a bit bad.
