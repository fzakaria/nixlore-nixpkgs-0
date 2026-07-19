From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closure-compiler: Add $JAVA_ARGS breakout to tweak the JVM
Date: Sun, 19 Jul 2026 12:24:41 +0000
Message-ID: <539324.c5015700146@nixpkgs.nixlore.dev>
In-Reply-To: <539324@nixpkgs.nixlore.dev>
References: <539324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539324#issuecomment-5015700146
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does this environment variable collide with anything else unintended? Should we maybe name it `NIX_JAVA_ARGS`?
