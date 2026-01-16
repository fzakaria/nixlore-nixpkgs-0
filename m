From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volk: remove gcc wrapper
Date: Fri, 16 Jan 2026 03:00:21 +0000
Message-ID: <480340.c3757886498@nixpkgs.nixlore.dev>
In-Reply-To: <480340@nixpkgs.nixlore.dev>
References: <480340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480340#issuecomment-3757886498
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480340`
Commit: [`ea415ea7994c4a03e95c24805301fd50dbebd4bd`](https://github.com/NixOS/nixpkgs/commit/ea415ea7994c4a03e95c24805301fd50dbebd4bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea415ea7994c4a03e95c24805301fd50dbebd4bd..pull/480340/head))
Merge: [`c7d3ebf799932cbfc89f6a2021b49212db23e464`](https://github.com/NixOS/nixpkgs/commit/c7d3ebf799932cbfc89f6a2021b49212db23e464)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/21052398444

---
### `x86_64-linux`

  :white_check_mark: 25 packages built:

- gnss-sdr
- gnuradio
- gnuradio.man
- gnuradioMinimal
- gnuradioMinimal.man
- gnuradioPackages.bladeRF
- gnuradioPackages.fosphor
- gnuradioPackages.gr-difi
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- inspectrum
- qradiolink
- satdump
- sdrpp
- sigdigger
- sigutils
- suscan
- suwidgets
- trunk-recorder
- volk

---
### `aarch64-linux`

  :white_check_mark: 25 packages built:

- gnss-sdr
- gnuradio
- gnuradio.man
- gnuradioMinimal
- gnuradioMinimal.man
- gnuradioPackages.bladeRF
- gnuradioPackages.fosphor
- gnuradioPackages.gr-difi
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- inspectrum
- qradiolink
- satdump
- sdrpp
- sigdigger
- sigutils
- suscan
- suwidgets
- trunk-recorder
- volk

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 11 packages failed to build:

- gnuradio
- gnuradio.man
- gnuradioMinimal
- gnuradioMinimal.man
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx (gqrx-portaudio)
- gqrx-gr-audio
- trunk-recorder

  :white_check_mark: 6 packages built:

- sdrpp
- sigdigger
- sigutils
- suscan
- suwidgets
- volk

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 11 packages failed to build:

- gnuradio
- gnuradio.man
- gnuradioMinimal
- gnuradioMinimal.man
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx (gqrx-portaudio)
- gqrx-gr-audio
- trunk-recorder

  :white_check_mark: 6 packages built:

- sdrpp
- sigdigger
- sigutils
- suscan
- suwidgets
- volk
