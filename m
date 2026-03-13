From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] vscode: add hicolor icon
Date: Fri, 13 Mar 2026 16:30:57 +0000
Message-ID: <474772.c4056399400@nixpkgs.nixlore.dev>
In-Reply-To: <474772@nixpkgs.nixlore.dev>
References: <474772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474772#issuecomment-4056399400
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 474772`
Commit: `fae35fc77b02cabcce875da9c9bfdaf7dc53d4ca`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- kiro

  :white_check_mark: 6 packages built:

- antigravity
- code-cursor
- vscode
- vscode-with-extensions
- vscodium
- windsurf

---

Error logs: `aarch64-darwin`

kiro
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/if27gn075apzddgj3w09f1fyz3n8lwg7-202511032205-Kiro-dmg-darwin-arm64.dmg
do not know how to unpack source archive /nix/store/if27gn075apzddgj3w09f1fyz3n8lwg7-202511032205-Kiro-dmg-darwin-arm64.dmg</pre>
