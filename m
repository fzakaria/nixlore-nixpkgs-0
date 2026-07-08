From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hugo: security issues < 0.163.1
Date: Wed, 08 Jul 2026 13:26:29 +0000
Message-ID: <539163.c4915267286@nixpkgs.nixlore.dev>
In-Reply-To: <539163@nixpkgs.nixlore.dev>
References: <539163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539163#issuecomment-4915267286
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We just need to bump it to the version that does not affected by these CVEs anymore, and backporting it. In this case we already have a newer version on unstable so we only need to backport it to stable :) . Do you want to do it, @savtrip ?
