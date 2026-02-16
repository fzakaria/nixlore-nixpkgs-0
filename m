From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qobuz-player: init at 0.7.1
Date: Mon, 16 Feb 2026 14:38:12 +0000
Message-ID: <488148.c3908839811@nixpkgs.nixlore.dev>
In-Reply-To: <488148@nixpkgs.nixlore.dev>
References: <488148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488148#issuecomment-3908839811
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [f505426](https://github.com/NixOS/nixpkgs/commit/f50542642ea29b70d60c553402e1dc7792313324) doesnt contain `versionCheckHook`

Correct. Is there any document making versionCheckHook a requirement or making it a best-practice? I'm maintaining a couple of other packages and it's the first time people mention it in a review. So I'm confused.
