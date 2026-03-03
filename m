From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] comfyui: init at 0.15.1
Date: Tue, 03 Mar 2026 09:48:22 +0000
Message-ID: <441841.c3989861882@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841#issuecomment-3989861882
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to `0.15.1`, works well especially after the ROCm strix halo fixes, I'm not seeing crashes anymore.
When using the gguf node I don't get any acceleration anymore (or maybe I never did?) so need to investigate.
