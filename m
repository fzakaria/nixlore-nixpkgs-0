From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctranslate2: explicitly set nvcc -gencode flags
Date: Mon, 14 Sep 2026 20:20:05 +0000
Message-ID: <562136.c5670254967@nixpkgs.nixlore.dev>
In-Reply-To: <562136@nixpkgs.nixlore.dev>
References: <562136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562136#issuecomment-5670254967
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No objection to this. The commit message does look a little messed up, though. Also, do you mean `cudaPackages.pkgs.ctranslate2` (note the indirection through `pkgs`)?
