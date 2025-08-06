From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_cudart: move *.pc file to lib/pkgconfig
Date: Wed, 06 Aug 2025 20:42:59 +0000
Message-ID: <429979.r3094212116@nixpkgs.nixlore.dev>
In-Reply-To: <429979@nixpkgs.nixlore.dev>
References: <429979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429979#pullrequestreview-3094212116
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fine to me, verified the files are moved, and was able to build packages (i.e., OpenCV) after the change, so at least nothing broke.

Reviewed-by: ConnorBaker <ConnorBaker@users.noreply.github.com>
