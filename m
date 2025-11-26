From: "andi242" <andi242@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf 144.0.2-1: building locally
Date: Wed, 26 Nov 2025 09:01:14 +0000
Message-ID: <465052.c3580256633@nixpkgs.nixlore.dev>
In-Reply-To: <465052@nixpkgs.nixlore.dev>
References: <465052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465052#issuecomment-3580256633
X-GitHub-Login: andi242
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on local build it's eating up all cpu (Ryzen 7 5700X3D) followed by eating up all the ram (32 GB) over the course of 1h+ compile time until the pc finally became unresponsive for a couple of minutes and then the build died.

the local log is pretty much the same as in hydra.

https://github.com/user-attachments/assets/c1c60251-532f-4edf-bf29-4c227880cc74

/edit: wrong screenshot
