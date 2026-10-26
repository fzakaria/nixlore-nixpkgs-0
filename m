From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deploy-rs: 0-unstable-2026-10-07 -> 1.0.0
Date: Mon, 26 Oct 2026 22:03:23 +0000
Message-ID: <576310.c6428403174@nixpkgs.nixlore.dev>
In-Reply-To: <576310@nixpkgs.nixlore.dev>
References: <576310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576310#issuecomment-6428403174
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the darwin failure:
```
error: derivation '/nix/store/v55j6f7n3lxdjxqq7diaznd9myj2ardy-deploy-rs-1.0.0.drv' specifies a sandbox profile, but this is only allowed when 'sandbox' is 'relaxed'
  1 package failed to build:
  deploy-rs
```
