From: "aoli-al" <aoli-al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Sun, 01 Feb 2026 17:30:11 +0000
Message-ID: <485812.c3831499079@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-3831499079
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, my mistake. I thought 25-b176.4 was a tag rather than a release.

Yes, I think it makes sense to wait until 2026.1 is released, so that jetbrains.* is aligned with the upstream.
If there is strong demand for JBR 25 in the meantime, we could consider providing it as a separate package.
