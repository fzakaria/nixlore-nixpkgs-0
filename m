From: "nuexq" <nuexq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batctl-tui: init at 2026.3.13
Date: Mon, 13 Jul 2026 14:04:10 +0000
Message-ID: <541191.c4958793866@nixpkgs.nixlore.dev>
In-Reply-To: <541191@nixpkgs.nixlore.dev>
References: <541191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541191#issuecomment-4958793866
X-GitHub-Login: nuexq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> any reason to not use the `finalAttrs` pattern here instead of defining the version in a let in block?

makes sense, my bad! just knew about it, I'll refactor to using it
