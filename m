From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] staging-next-25.11 iteration 2 - 2025-12-27
Date: Mon, 29 Dec 2025 15:52:34 +0000
Message-ID: <475079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475079
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Helpful links

- workflow docs: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging
- important jobs:
  https://hydra.nixos.org/job/nixpkgs/staging-next-25.11/unstable#tabs-constituents
  https://hydra.nixos.org/job/nixpkgs/staging-next-25.11/darwin-tested#tabs-constituents
  https://hydra.nixos.org/job/nixos/staging-next-25.11-small/tested#tabs-constituents
- jobsets:
  https://hydra.nixos.org/jobset/nixpkgs/staging-next-25.11
  https://hydra.nixos.org/jobset/nixos/staging-next-25.11-small
- nix-review reports: https://malob.github.io/nix-review-tools-reports/
- previous staging-next-25.11: https://github.com/NixOS/nixpkgs/pull/468267

##### Important breakages
- [x] man fails on aarch64-darwin ([link to below](#issuecomment-3704829596))

---
GitHub: https://github.com/NixOS/nixpkgs/pull/475079
base-commit: 348a10c96f44af305b827876e1ce65b920ca2971
