From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetrio-desktop: 9 -> 10
Date: Wed, 17 Sep 2025 08:38:06 +0000
Message-ID: <443655.c3301948418@nixpkgs.nixlore.dev>
In-Reply-To: <443655@nixpkgs.nixlore.dev>
References: <443655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443655#issuecomment-3301948418
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 443655`
Commit: `4dc142059650b381748c262623a08ebc6f6f9eb7`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tetrio-plus

  :white_check_mark: 1 package built:

- tetrio-desktop

---

Error logs: `x86_64-linux`

tetrio-plus
<pre>Running phase: unpackPhase
unpacking source archive /nix/store/7jlsvrb2nhl850pfs86i8ca6qsh23pr2-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
patching file package.json
Hunk #1 FAILED at 14.
1 out of 1 hunk FAILED -- saving rejects to file package.json.rej</pre>
