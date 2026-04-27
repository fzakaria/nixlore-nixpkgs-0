From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_crt: do not patch math headers on >=13.2
Date: Mon, 27 Apr 2026 12:15:35 +0000
Message-ID: <513972.c4326872930@nixpkgs.nixlore.dev>
In-Reply-To: <513972@nixpkgs.nixlore.dev>
References: <513972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513972#issuecomment-4326872930
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513972 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `01d468622e3a767e1951bf72c78eeb49990383ac`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nixpkgs-manual
