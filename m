From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] google-cloud-sdk: ensure determinism by not writing python bytecode
Date: Mon, 20 Oct 2025 07:31:38 +0000
Message-ID: <453670.c3420911050@nixpkgs.nixlore.dev>
In-Reply-To: <453670@nixpkgs.nixlore.dev>
References: <453670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453670#issuecomment-3420911050
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453670`
Commit: [`32d9fed9c100217bd519a038456f355c4261c39b`](https://github.com/NixOS/nixpkgs/commit/32d9fed9c100217bd519a038456f355c4261c39b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/32d9fed9c100217bd519a038456f355c4261c39b..pull/453670/head))
Merge: [`6ee01b97a673e24631f5a43b792fe7baec055260`](https://github.com/NixOS/nixpkgs/commit/6ee01b97a673e24631f5a43b792fe7baec055260)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/18645109426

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

  :white_check_mark: 3 packages built:

- cve-bin-tool
- cve-bin-tool.dist
- google-cloud-sdk

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- cve-bin-tool
- cve-bin-tool.dist
- google-cloud-sdk
