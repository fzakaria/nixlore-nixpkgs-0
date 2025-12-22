From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcu: 4.0.30 -> 4.0.31
Date: Mon, 22 Dec 2025 14:36:48 +0000
Message-ID: <473223.r3604325131@nixpkgs.nixlore.dev>
In-Reply-To: <473223@nixpkgs.nixlore.dev>
References: <473223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473223#pullrequestreview-3604325131
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 473223`
Commit: `73c8a23aac915caf155e1be04e3adcdcdb83edef`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- rcu

---

https://github.com/user-attachments/assets/5957e673-5671-4ac5-8235-5a0333e15355

LGTM.

---

Re: Deleted `nixpkgs-review-gha` results:

This package is excluded from Hydra because acquiring the `src` requires a purchase. Since it is excluded, the eval result on the PR gives 0 rebuilds. `nixpkgs-review-gha` uses the eval result, so it doesn't build anything.

To get a useful result like the above, you'll need to run `nixpkgs-review` on your machine, and don't setup / disable usage of PR eval results to use local evaluation.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
