From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: megacmd: Crash after typing commands
Date: Tue, 11 Nov 2025 16:29:52 +0000
Message-ID: <459126.c3517761865@nixpkgs.nixlore.dev>
In-Reply-To: <459126@nixpkgs.nixlore.dev>
References: <459126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459126#issuecomment-3517761865
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should try the patch anyway. The fact that the patch is applied to readline instead of megacmd means it probably fixes things for other packages too.
