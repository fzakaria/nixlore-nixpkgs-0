From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgpu-native: 27.0.4.0 -> 29.0.1.1
Date: Tue, 20 Oct 2026 09:24:27 +0000
Message-ID: <575046.r5583188541@nixpkgs.nixlore.dev>
In-Reply-To: <575046@nixpkgs.nixlore.dev>
References: <575046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575046#pullrequestreview-5583188541
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All passing on darwin without sandbox (with sandbox the Python tests fail because the GPU device could not be acquired)

Reviewed-by: niklaskorz <niklaskorz@users.noreply.github.com>
