From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: fix build determinism
Date: Thu, 23 Oct 2025 14:37:05 +0000
Message-ID: <454750.c3437384096@nixpkgs.nixlore.dev>
In-Reply-To: <454750@nixpkgs.nixlore.dev>
References: <454750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454750#issuecomment-3437384096
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454750`
Commit: [`9a2c712f1c90d42e42a57ff0590591aa11e46a58`](https://github.com/NixOS/nixpkgs/commit/9a2c712f1c90d42e42a57ff0590591aa11e46a58) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9a2c712f1c90d42e42a57ff0590591aa11e46a58..pull/454750/head))
Merge: [`cce182ed1ef97fe2bdce1b989de2f1a800791343`](https://github.com/NixOS/nixpkgs/commit/cce182ed1ef97fe2bdce1b989de2f1a800791343)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/18750211822

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- cve-bin-tool
- cve-bin-tool.dist
- google-cloud-sdk
- google-cloud-sdk-gce

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- cve-bin-tool
- cve-bin-tool.dist
- google-cloud-sdk
- google-cloud-sdk-gce

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- cve-bin-tool
- cve-bin-tool.dist

  :white_check_mark: 1 package built:

- google-cloud-sdk

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- cve-bin-tool
- cve-bin-tool.dist

  :white_check_mark: 1 package built:

- google-cloud-sdk
