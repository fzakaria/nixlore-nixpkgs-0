From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Thu, 30 Apr 2026 19:43:51 +0000
Message-ID: <482821.c4355648388@nixpkgs.nixlore.dev>
In-Reply-To: <482821@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#issuecomment-4355648388
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482821`
Commit: `9e9ba11e0d125feae71c28b8c308d446af9917fa`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- kiro

  :white_check_mark: 8 packages built:

- antigravity
- code-cursor
- vscode
- vscode-extension-update
- vscode-extensions.anthropic.claude-code
- vscode-with-extensions
- vscodium
- windsurf

---

Error logs: `aarch64-darwin`

kiro
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/10knw4zipvmgjashbvsb9x3kxvd4m8n2-kiro-ide-0.11.133-stable-darwin-arm64.dmg
do not know how to unpack source archive /nix/store/10knw4zipvmgjashbvsb9x3kxvd4m8n2-kiro-ide-0.11.133-stable-darwin-arm64.dmg</pre>
