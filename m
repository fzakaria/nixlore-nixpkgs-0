From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] charls: 2.4.3 -> 2.4.4
Date: Sun, 14 Jun 2026 16:27:41 +0000
Message-ID: <529741.c4702355638@nixpkgs.nixlore.dev>
In-Reply-To: <529741@nixpkgs.nixlore.dev>
References: <529741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529741#issuecomment-4702355638
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 529741`
Commit: `f37576412cbef3c65ebefae51f06b8f3eb6a92d1`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.highdicom
- python313Packages.pillow-jpls
- python313Packages.pyjpegls
- python314Packages.highdicom
- python314Packages.pillow-jpls
- python314Packages.pyjpegls

  :white_check_mark: 14 packages built:

- charls
- copyparty
- copyparty-full-buggy
- copyparty-most
- orthanc
- orthanc-framework
- orthanc-plugin-dicomweb
- python313Packages.fabio
- python313Packages.hdf5plugin
- python313Packages.nexusformat
- python314Packages.fabio
- python314Packages.hdf5plugin
- python314Packages.nexusformat
- silx
