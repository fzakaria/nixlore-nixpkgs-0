From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megacmd: 1.7.0 -> 2.5.2
Date: Sun, 19 Apr 2026 19:22:34 +0000
Message-ID: <503260.c4276637935@nixpkgs.nixlore.dev>
In-Reply-To: <503260@nixpkgs.nixlore.dev>
References: <503260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503260#issuecomment-4276637935
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`strictDeps = true` causes install check failure for unknown reason. I do not have time to investigate it right now. I will probably leave it to a future PR.
