From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jarl: 0.4.0 -> 0.5.0
Date: Sat, 18 Apr 2026 20:57:07 +0000
Message-ID: <511219.c4274550932@nixpkgs.nixlore.dev>
In-Reply-To: <511219@nixpkgs.nixlore.dev>
References: <511219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511219#issuecomment-4274550932
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

indeed, git is needed for some new tests, and it had to be added to nativebuildinputs (it's not needed at runtime). I was relying too much on ryantm, I thought I'd get notified if an update fails. I'll be more careful next time.Thanks!
