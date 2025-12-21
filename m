From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Sun, 21 Dec 2025 12:27:28 +0000
Message-ID: <449939.c3678752190@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3678752190
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce with:

Nixpkgs: 26.05.20251211.2fbfb1d
lanzaboote: https://github.com/nix-community/lanzaboote/tree/e8c096ade12ec9130ff931b0f0e25d2f1bc63607
impermanence: https://github.com/nix-community/impermanence/tree/4b3e914cdf97a5b536a889e939fb2fd2b043a170
Linux 6.18
systemd-boot unlock LUKS with TPM
CPU: AMD Ryzen 7 7840H
