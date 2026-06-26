From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] m1n1: 1.5.2 -> 1.6.0, fix font
Date: Fri, 26 Jun 2026 12:00:19 +0000
Message-ID: <535599.c4809377345@nixpkgs.nixlore.dev>
In-Reply-To: <535599@nixpkgs.nixlore.dev>
References: <535599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535599#issuecomment-4809377345
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably worth backporting. From the changelogs I can see, there doesn't appear to be any breaking changes, other than the gpu initdata changes, which will be important for the future releases. @yuyuyureka and @flokl what are your thoughts?
