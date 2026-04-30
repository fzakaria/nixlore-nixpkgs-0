From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: disable deprecated `CRYPTO_USER_API`
Date: Thu, 30 Apr 2026 12:56:45 +0000
Message-ID: <515048.c4352628102@nixpkgs.nixlore.dev>
In-Reply-To: <515048@nixpkgs.nixlore.dev>
References: <515048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515048#issuecomment-4352628102
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like iwd does not use it any more either: https://git.kernel.org/pub/scm/network/wireless/iwd.git/commit/?id=b3e617838d64ab16eaf484e13a9deff9e8bf84bf
