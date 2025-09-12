From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Apply patch to fix endianess detection
Date: Fri, 12 Sep 2025 16:21:46 +0000
Message-ID: <437668.c3285938077@nixpkgs.nixlore.dev>
In-Reply-To: <437668@nixpkgs.nixlore.dev>
References: <437668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437668#issuecomment-3285938077
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.nginx` failures on aarch64-linux and aarch64-darwin aren't new, bypassing the requirement.
