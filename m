From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.triton: always support ROCm
Date: Tue, 26 Aug 2025 00:28:50 +0000
Message-ID: <436500.c3222140072@nixpkgs.nixlore.dev>
In-Reply-To: <436500@nixpkgs.nixlore.dev>
References: <436500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436500#issuecomment-3222140072
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fairly confident this is an improvement over the current state as it unbreaks the `torchWithRocm` build.

review failures seem to be already broken.
