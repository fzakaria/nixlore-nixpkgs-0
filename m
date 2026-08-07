From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.paddlepaddle: fix build with cudaSupport
Date: Fri, 07 Aug 2026 07:34:01 +0000
Message-ID: <550027.c5213950459@nixpkgs.nixlore.dev>
In-Reply-To: <550027@nixpkgs.nixlore.dev>
References: <550027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550027#issuecomment-5213950459
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550027 --extra-nixpkgs-config '{ cudaSupport = true; allowUnfree = true; }'`
Commit: `6ff190260e2cc33bb2f1088b988ab4e3e50e7623`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.paddleocr
- python313Packages.paddlepaddle
