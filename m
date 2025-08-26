From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_86Box:_doesn=E2=80=99t_launch_(missing_libgcrypt)?=
Date: Tue, 26 Aug 2025 21:59:33 +0000
Message-ID: <437267.c3225855413@nixpkgs.nixlore.dev>
In-Reply-To: <437267@nixpkgs.nixlore.dev>
References: <437267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437267#issuecomment-3225855413
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, thanks for pointing that out. This only happens with enableVncRenderer = true (which builds as of 86Box 5.0).
