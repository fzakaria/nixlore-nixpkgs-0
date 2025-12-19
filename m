From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpir: fix build with GCC 15
Date: Fri, 19 Dec 2025 19:31:41 +0000
Message-ID: <472428.c3676285208@nixpkgs.nixlore.dev>
In-Reply-To: <472428@nixpkgs.nixlore.dev>
References: <472428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472428#issuecomment-3676285208
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 472428`
Commit: `c0ccd9e7933b10001f81deb7eb9d975fa488b100`

---
### `x86_64-linux`

  :x: 15 packages failed to build:

- gnss-sdr
- gnuradio
- gnuradio.man
- gnuradioPackages.bladeRF
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- polymake
- qradiolink
- sage
- sageWithDoc
- singular
- trunk-recorder

  :white_check_mark: 11 packages built:

- alkimia
- gfan
- gnuradioMinimal
- gnuradioMinimal.man
- gnuradioPackages.fosphor
- gnuradioPackages.gr-difi
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- inspectrum
- kmymoney
- mpir
