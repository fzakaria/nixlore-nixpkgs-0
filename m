From: "piyush-1337" <piyush-1337@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clice: init at 1.0.0
Date: Mon, 16 Nov 2026 19:39:44 +0000
Message-ID: <589075.c6927091457@nixpkgs.nixlore.dev>
In-Reply-To: <589075@nixpkgs.nixlore.dev>
References: <589075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589075#issuecomment-6927091457
X-GitHub-Login: piyush-1337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into some other bazel packages like `verible`, but I dont see a clear path to bundle every dependency together from source, given the custom registry and xclang's prebuilt binaries. If a more experienced person wants to take over please do so. I just want to see `clice` land in nixpkgs 😄.
