From: "LovesTha" <LovesTha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: orca-slicer: can't install due to dependency on insecure package
Date: Fri, 01 Aug 2025 05:05:24 +0000
Message-ID: <429433.c3142186283@nixpkgs.nixlore.dev>
In-Reply-To: <429433@nixpkgs.nixlore.dev>
References: <429433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429433#issuecomment-3142186283
X-GitHub-Login: LovesTha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/SoftFever/OrcaSlicer/blob/main/src/slic3r/CMakeLists.txt#L694 Implies Orca slicer is already using webkit2 4.1 since last year, so that cherry pick isn't going to solve it?
