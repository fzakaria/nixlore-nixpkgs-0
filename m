From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-26.05 backport] nodejs: fix build with latest OpenSSL
Date: Sat, 05 Sep 2026 22:19:35 +0000
Message-ID: <559833.c5555170074@nixpkgs.nixlore.dev>
In-Reply-To: <559833@nixpkgs.nixlore.dev>
References: <559833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559833#issuecomment-5555170074
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 559833 --package-regex nodejs`
Commit: `67680953e3dd8215e186bba0b21d9a589c3d0284`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- nodejs_22
- nodejs_26

  :white_check_mark: 4 packages built:

- nodejs-slim
- nodejs-slim_22
- nodejs-slim_26
- nodejsInstallExecutables
