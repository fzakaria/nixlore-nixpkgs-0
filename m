From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] nixos: Set mmap ASLR entropy to a safe default on AArch64
Date: Sun, 26 Apr 2026 15:43:51 +0000
Message-ID: <513687.c4322394065@nixpkgs.nixlore.dev>
In-Reply-To: <513687@nixpkgs.nixlore.dev>
References: <513687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513687#issuecomment-4322394065
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous PR was merged to release-25.11: https://github.com/NixOS/nixpkgs/pull/511239
Not sure why it is complaining now, but I would rather not wait another entire staging cycle to fix this in stable.
