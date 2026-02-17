From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extism-js: 1.5.1 -> 1.6.0
Date: Tue, 17 Feb 2026 12:50:05 +0000
Message-ID: <490916.r3813792563@nixpkgs.nixlore.dev>
In-Reply-To: <490916@nixpkgs.nixlore.dev>
References: <490916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490916#pullrequestreview-3813792563
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
machine # [   73.338115] immich[972]: [Nest] 972  - 02/17/2026, 12:42:44 PM     LOG [Microservices:PluginService] Plugin immich-core is up to date (version 2.0.1). Skipping
machine # [   73.344091] immich[972]: [Nest] 972  - 02/17/2026, 12:42:44 PM     LOG [Microservices:PluginService] Successfully processed core plugin: immich-core (version 2.0.1)
machine # [   73.477153] immich[972]: [Nest] 972  - 02/17/2026, 12:42:44 PM     LOG [Microservices:PluginService] Successfully loaded plugin: immich-core
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 490916 --additional-package immich.tests`
Commit: `af4533798a588ae634005268cb9d8b018f752652`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- extism-js
- immich
- immich.tests.immich
- immich.tests.immich-vectorchord-migration
- immich.tests.immich-vectorchord-reindex

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
