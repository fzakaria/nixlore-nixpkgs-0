From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.tempest: fix urllib3 compatibility
Date: Sun, 04 Jan 2026 16:40:10 +0000
Message-ID: <476751.c3708235486@nixpkgs.nixlore.dev>
In-Reply-To: <476751@nixpkgs.nixlore.dev>
References: <476751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476751#issuecomment-3708235486
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476751`
Commit: [`bcc17b86258a46361003b35eb64214090e8c4d78`](https://github.com/NixOS/nixpkgs/commit/bcc17b86258a46361003b35eb64214090e8c4d78) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bcc17b86258a46361003b35eb64214090e8c4d78..pull/476751/head))
Merge: [`dabeb46f327eb99958879b185dc42473415fd112`](https://github.com/NixOS/nixpkgs/commit/dabeb46f327eb99958879b185dc42473415fd112)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/20695633275

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
- python314Packages.tempest
- python314Packages.tempest.dist

  :white_check_mark: 12 packages built:

- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient-full
- openstackclient-full.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- python313Packages.tempest
- python313Packages.tempest.dist

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
- python314Packages.tempest
- python314Packages.tempest.dist

  :white_check_mark: 12 packages built:

- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient-full
- openstackclient-full.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- python313Packages.tempest
- python313Packages.tempest.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist

  :white_check_mark: 14 packages built:

- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient-full
- openstackclient-full.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- python313Packages.tempest
- python313Packages.tempest.dist
- python314Packages.tempest
- python314Packages.tempest.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist

  :white_check_mark: 14 packages built:

- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient-full
- openstackclient-full.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- python313Packages.tempest
- python313Packages.tempest.dist
- python314Packages.tempest
- python314Packages.tempest.dist
