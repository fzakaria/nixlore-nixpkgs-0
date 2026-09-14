From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctranslate2: explicitly set nvcc -gencode flags
Date: Mon, 14 Sep 2026 20:33:00 +0000
Message-ID: <562136.c5670412401@nixpkgs.nixlore.dev>
In-Reply-To: <562136@nixpkgs.nixlore.dev>
References: <562136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562136#issuecomment-5670412401
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed messed up commit message. Now reads:
> Verified builds both with and without `cudaPackages = cudaPackages_13`
override, on x86_64-linux and aarch64-linux
