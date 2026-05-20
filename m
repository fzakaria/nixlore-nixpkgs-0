From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bambu-studio: blank 3D viewport on Wayland (NVIDIA)
Date: Wed, 20 May 2026 07:22:06 +0000
Message-ID: <498311.c4495649750@nixpkgs.nixlore.dev>
In-Reply-To: <498311@nixpkgs.nixlore.dev>
References: <498311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498311#issuecomment-4495649750
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I've added an opt-in option called `withNvidiaGLWorkaround` in #522161 which should solve this exact problem.
