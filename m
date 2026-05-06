From: "MathyV" <MathyV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bambu-studio: blank 3D viewport on Wayland (NVIDIA)
Date: Wed, 06 May 2026 13:28:03 +0000
Message-ID: <498311.c4388517374@nixpkgs.nixlore.dev>
In-Reply-To: <498311@nixpkgs.nixlore.dev>
References: <498311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498311#issuecomment-4388517374
X-GitHub-Login: MathyV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually a known issue with Bambu Studio, the flatpak probably has the "fix" which is for now setting some environment variables included:

https://github.com/bambulab/BambuStudio/issues/5166
