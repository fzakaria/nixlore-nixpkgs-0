From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] models-dev: sdk-v0.0.5-unstable-2026-07-07 -> sdk-v0.0.5-unstable-2026-07-17
Date: Fri, 17 Jul 2026 07:42:08 +0000
Message-ID: <542778.c5000274359@nixpkgs.nixlore.dev>
In-Reply-To: <542778@nixpkgs.nixlore.dev>
References: <542778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542778#issuecomment-5000274359
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`opencode-desktop` build issue specific to gha.

```
  opencode-desktop> FATAL ERROR: Ineffective mark-compacts near heap limit Allocation failed - JavaScript heap out of memory
```


We already had that in #542697. Local build wirks fine.
