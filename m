From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 580.95.05 -> 580.105.08 (x86_64 only)
Date: Tue, 11 Nov 2025 10:35:44 +0000
Message-ID: <458794.c3516199172@nixpkgs.nixlore.dev>
In-Reply-To: <458794@nixpkgs.nixlore.dev>
References: <458794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458794#issuecomment-3516199172
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you are probably one of the single digit NixOS users this affects (referring to Blackwell GPU + 8k resolution at high refresh rate), I'll leave it to you if that is acceptable (in other words, just give me the sign and I'll go ahead with the merge). I have tested this release on 1920x1080@60Hz (DP), 3840x2160@60Hz (DP 1.4), 3840x2160@120Hz with VRR (HDMI 2) and noticed no issues.
