From: "maxhbr" <maxhbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nrfutil: 7.13.0 -> 8.1.1, package all installables
Date: Mon, 13 Oct 2025 13:42:29 +0000
Message-ID: <440671.c3397594566@nixpkgs.nixlore.dev>
In-Reply-To: <440671@nixpkgs.nixlore.dev>
References: <440671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440671#issuecomment-3397594566
X-GitHub-Login: maxhbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also successfully tested (flashing of zephyr application) with a current `nRF54L15 DK`

Also:
```
$ nrfutil device device-info
serial_number: 001057714709
        boardVersion: PCA10156
        deviceFamily: NRF54L_FAMILY
        deviceName: nRF54L15
        deviceVersion: NRF54L15_xxAA_REV1
        jlinkObFirmwareVersion: J-Link OB-nRF5340-NordicSemi compiled Apr 11 2024 17:44:26
```
