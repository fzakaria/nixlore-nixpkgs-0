From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-core: init at 1.0.1
Date: Sat, 04 Jul 2026 22:15:02 +0000
Message-ID: <538483.c4883969951@nixpkgs.nixlore.dev>
In-Reply-To: <538483@nixpkgs.nixlore.dev>
References: <538483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538483#issuecomment-4883969951
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538483 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.cuda-core --package python3Packages.cuda-core.gpuCheck`
Commit: `9a58143dca7e9a08df14b522ad65556e2d03f53e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python3Packages.cuda-core.gpuCheck

  :white_check_mark: 1 package built:

- python3Packages.cuda-core
