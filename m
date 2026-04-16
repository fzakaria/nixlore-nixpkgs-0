From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix more icon by moving to valid path
Date: Thu, 16 Apr 2026 10:57:13 +0000
Message-ID: <510521.c4259469474@nixpkgs.nixlore.dev>
In-Reply-To: <510521@nixpkgs.nixlore.dev>
References: <510521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510521#issuecomment-4259469474
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: build failure of shipwright appears unrelated, it's a stale FOD hash for its `src` (cc @matteo-pacini)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 510521`
Commit: `ee7da28cd1f5c8b2b4ac25481dbb093a850da324`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- shipwright

  :white_check_mark: 2 packages built:

- solidtime-desktop
- termius
