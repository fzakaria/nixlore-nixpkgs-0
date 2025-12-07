From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/facter: type mismatch when parsing driver_modules
Date: Sun, 07 Dec 2025 15:57:28 +0000
Message-ID: <468710.c3622375816@nixpkgs.nixlore.dev>
In-Reply-To: <468710@nixpkgs.nixlore.dev>
References: <468710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468710#issuecomment-3622375816
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build can evaluate when using standalone `nixos-facter` with the same file. Below is the file in question:

[facter.json](https://github.com/user-attachments/files/24016617/facter.json)
