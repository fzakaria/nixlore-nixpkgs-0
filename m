From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: 0.50.0 -> 0.51.0
Date: Thu, 02 Jul 2026 11:08:00 +0000
Message-ID: <537174.r4616885420@nixpkgs.nixlore.dev>
In-Reply-To: <537174@nixpkgs.nixlore.dev>
References: <537174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537174#pullrequestreview-4616885420
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Game playing as expected, save files loading.
```
[06:07:14.287 *] Crash handler installed
[06:07:14.590 *] Loading config file: /nix/store/xp0p71a3z764n0hpwjl05ywp6qhjvhm5-openmw-0.51.0/etc/openmw/openmw.cfg
[06:07:14.592 *] Loading config file: /home/keenan/.config/openmw/openmw.cfg
[06:07:14.593 *] Logs dir: /home/keenan/.config/openmw/
[06:07:14.593 *] User data dir: /home/keenan/.local/share/openmw/
[06:07:14.593 *] Screenshots dir: /home/keenan/.local/share/openmw/screenshots
[06:07:14.594 I] OpenMW version 0.51.0
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537174`
Commit: `48d0eadf27bd4e39efedb88b355bc35371bfc3d3`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- openmw
- portmod

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
