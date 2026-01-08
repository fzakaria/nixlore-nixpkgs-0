From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_xanmod_latest: 6.18.2 -> 6.18.3
Date: Thu, 08 Jan 2026 15:19:18 +0000
Message-ID: <476831.r3639908954@nixpkgs.nixlore.dev>
In-Reply-To: <476831@nixpkgs.nixlore.dev>
References: <476831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476831#pullrequestreview-3639908954
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can't build this exact PR because it's targeting staging, but it's successful [against master](https://github.com/eljamm/nixpkgs/commit/55b6de223c7e59aeb6cd79dfe4e4b2e7df1e3532):

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package linux_xanmod_latest`
Commit: `55b6de223c7e59aeb6cd79dfe4e4b2e7df1e3532`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- linux_xanmod_latest
- linux_xanmod_latest.dev (linux_xanmod_latest.dev.dev, linux_xanmod_latest.dev.modules)
- linux_xanmod_latest.modules (linux_xanmod_latest.modules.dev, linux_xanmod_latest.modules.modules)

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
