From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskwarrior2: fix build with cmake 4
Date: Fri, 10 Oct 2025 19:46:39 +0000
Message-ID: <449892.r3325705919@nixpkgs.nixlore.dev>
In-Reply-To: <449892@nixpkgs.nixlore.dev>
References: <449892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449892#pullrequestreview-3325705919
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of hosting the patch in `nixpkgs`, wouldn't it be a good idea to fetch the patches from upstream using `fetchpatch` instead ?
