From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: remove superfluous pythonOlder "3.7"
Date: Wed, 14 Jan 2026 10:02:39 +0000
Message-ID: <479981.c3748745188@nixpkgs.nixlore.dev>
In-Reply-To: <479981@nixpkgs.nixlore.dev>
References: <479981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479981#issuecomment-3748745188
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No new failures
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479981`
Commit: `5a3ac7e43c7fe2e4bc157b644ace79b193fc2a13`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python314Packages.jupyter-collaboration
- python314Packages.jupyter-collaboration.dist
- python314Packages.jupyter-server-ydoc
- python314Packages.jupyter-server-ydoc.dist

  :white_check_mark: 8 packages built:

- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-server-fileid
- python313Packages.jupyter-server-fileid.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python314Packages.jupyter-server-fileid
- python314Packages.jupyter-server-fileid.dist
