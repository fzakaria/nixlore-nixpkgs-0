From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] staging-next-26.05 iteration 8 - 2026-09-29
Date: Tue, 29 Sep 2026 13:29:56 +0000
Message-ID: <568258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568258
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Helpful links

- workflow docs: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging
- important jobs:
  https://hydra.nixos.org/job/nixpkgs/staging-next-26.05/unstable#tabs-constituents
  https://hydra.nixos.org/job/nixpkgs/staging-next-26.05/darwin-tested#tabs-constituents
  https://hydra.nixos.org/job/nixos/staging-next-26.05-small/tested#tabs-constituents
- jobsets:
  https://hydra.nixos.org/jobset/nixpkgs/staging-next-26.05
  https://hydra.nixos.org/jobset/nixos/staging-next-26.05-small
- nix-review reports: https://malob.github.io/nix-review-tools-reports/
- previous staging-next-26.05: https://github.com/NixOS/nixpkgs/pull/563094

##### Important breakages
- [ ] `python3Packages.social-auth-core`; see below [here](#issuecomment-5991198778) and [here](#issuecomment-6031216280)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568258
base-commit: 02888832ed4b0d047728e8b310ca94bf47a603a0
