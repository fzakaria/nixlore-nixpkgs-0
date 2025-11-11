From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubernetes: invalid IPv6 host
Date: Tue, 11 Nov 2025 06:57:28 +0000
Message-ID: <456143.c3515252675@nixpkgs.nixlore.dev>
In-Reply-To: <456143@nixpkgs.nixlore.dev>
References: <456143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456143#issuecomment-3515252675
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not in favor of it.

Thanks!

> How would security updates work for such pinned patch versions? How would we argue other packages aren't allowed to bring their own Go toolchain, too?

Not, and only "size/impact" arguments, I suppose.

(So, I largely agree, I just think we should at least make our decision to not follow kubernetes upstream explicit. )
