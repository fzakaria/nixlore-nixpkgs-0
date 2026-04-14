From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ente: migrate test from minio to garage, minor fixes
Date: Tue, 14 Apr 2026 17:51:57 +0000
Message-ID: <509708.c4246018377@nixpkgs.nixlore.dev>
In-Reply-To: <509708@nixpkgs.nixlore.dev>
References: <509708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509708#issuecomment-4246018377
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not so sure about documenting quite a lot of garage specifics inside ente docs. Seems like something that should probably be just a link to either some nixos garage docs or some wiki.

I agree, it's generally more to set up with garage. But admittedly, I am struggling a bit to remove information without making the guide hard to follow. Any pointers on what you would like to omit?

> In general: i don't think the md is reachable in any other way then then the GitHub Code Browser? So maybe this whole thing would be better served with beeing inside wiki.nixos.org? 🙈

Good point! Seems like I forgot to include the meta attribute on the module a while back 😅 I added that in now.
