From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blesh: 0.4.0-devel3 -> 0.4.0-devel3-unstable-2026-03-10
Date: Sat, 06 Jun 2026 16:20:08 +0000
Message-ID: <521218.c4639643655@nixpkgs.nixlore.dev>
In-Reply-To: <521218@nixpkgs.nixlore.dev>
References: <521218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521218#issuecomment-4639643655
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone seeing cursor disappear, run the following command:

```
rm -rf ~/.cache/blesh/ ~/.local/state/blesh/
```
