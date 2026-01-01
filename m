From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: AMD Radeon RX 6700 GPU timeout and Vulkan ICD discovery failure on NixOS
Date: Thu, 01 Jan 2026 21:13:43 +0000
Message-ID: <475609.c3704113629@nixpkgs.nixlore.dev>
In-Reply-To: <475609@nixpkgs.nixlore.dev>
References: <475609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475609#issuecomment-3704113629
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reinstalling rarely solves anything with Nix*.  You can check for corruption by `nix-store --verify --check-contents`
