From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: fix build against CUDA 13.3+
Date: Tue, 06 Oct 2026 08:20:58 +0000
Message-ID: <568676.c6012302100@nixpkgs.nixlore.dev>
In-Reply-To: <568676@nixpkgs.nixlore.dev>
References: <568676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568676#issuecomment-6012302100
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Updated to `fetchpatch2`, added more strict `cudaAtLeast` guard).
