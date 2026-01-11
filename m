From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: 3.0.2 -> 3.1.1
Date: Sun, 11 Jan 2026 09:14:33 +0000
Message-ID: <478915.c3734286851@nixpkgs.nixlore.dev>
In-Reply-To: <478915@nixpkgs.nixlore.dev>
References: <478915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478915#issuecomment-3734286851
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I should stay more up-to-date on these… following the RSS feed from GitLab now)

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478915`
Commit: `2d7aed449f9137f862108f84f2850c3cc7ff2ade`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- coolercontrol.coolercontrol-gui
- coolercontrol.coolercontrol-ui-data
- coolercontrol.coolercontrold
- nixpkgs-manual

---

Please fix the CI failure (`nix-shell --run treefmt` in your Nixpkgs clone, or whatever the new CLI equivalent to that is). I'll rebuild my system with the bump to check that it works.

Edit: LGTM otherwise.

https://github.com/user-attachments/assets/230f4fc0-a0e1-43bd-8ca9-aba56e7f5dfe
