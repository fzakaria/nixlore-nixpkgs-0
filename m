From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: fix TestAzuriteGeneric.Empty exclusion on x86_64-darwin
Date: Sun, 08 Mar 2026 20:13:11 +0000
Message-ID: <498008.c4019907894@nixpkgs.nixlore.dev>
In-Reply-To: <498008@nixpkgs.nixlore.dev>
References: <498008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498008#issuecomment-4019907894
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is currently broken on Hydra[^1], so I believe targeting `master` is correct.

[^1]: https://hydra.nixos.org/build/322267184
