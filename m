From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taplo: use native-tls to trust the system CA store
Date: Wed, 21 Oct 2026 06:23:32 +0000
Message-ID: <576569.c6309542760@nixpkgs.nixlore.dev>
In-Reply-To: <576569@nixpkgs.nixlore.dev>
References: <576569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576569#issuecomment-6309542760
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, what do you think about using https://github.com/rustls/rustls-platform-verifier instead of switching back to openssl?
