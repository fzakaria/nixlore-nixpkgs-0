From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/influxdb: refactor
Date: Tue, 27 Jan 2026 00:20:24 +0000
Message-ID: <484156.r3708600293@nixpkgs.nixlore.dev>
In-Reply-To: <484156@nixpkgs.nixlore.dev>
References: <484156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484156#pullrequestreview-3708600293
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks a lot for this refactor!

This impoves the situation around overriding (and section renaming #481350) quite a bit.

I can confirm that there is no eval change and that it seems to behave like i would expect it.

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
