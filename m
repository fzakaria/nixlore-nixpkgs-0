From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] botan3: 3.13.0 -> 3.14.1
Date: Fri, 06 Nov 2026 07:49:16 +0000
Message-ID: <583520.c6679978976@nixpkgs.nixlore.dev>
In-Reply-To: <583520@nixpkgs.nixlore.dev>
References: <583520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583520#issuecomment-6679978976
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But that patch modifies the tests, which is not production code, while the patches in this PR modify the production code. I'm much less worried just patching the tests, especially since it has been accepted in KeePassXC.
