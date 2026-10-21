From: "bohanubis" <bohanubis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.acpi_call: install module through modules_install
Date: Wed, 21 Oct 2026 15:59:04 +0000
Message-ID: <575394.c6320395962@nixpkgs.nixlore.dev>
In-Reply-To: <575394@nixpkgs.nixlore.dev>
References: <575394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575394#issuecomment-6320395962
X-GitHub-Login: bohanubis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so I got it to boot but I mean
https://github.com/user-attachments/assets/ab0bf598-73b7-4e47-be84-1395a28434e7

I'll keep this updated

so I'm using
nix build github:bohanubis/bohnixpkgs/acpi-call-fix#linuxPackages_latest.acpi_call
nix build github:B4dM4n/nixpkgs/acpi-call-module-signing\#linuxPackages_latest.acpi_call

https://github.com/user-attachments/assets/4de695d9-8698-43b6-a535-9f40a2ed2faf

anyway idk why this is happening but ill try figuring it out without changing the links
