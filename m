From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.triton: 3.5.1 -> 3.6.0; python3Packages.torch: 2.9.1 -> 2.10.0
Date: Thu, 28 May 2026 12:07:49 +0000
Message-ID: <484881.c4563820858@nixpkgs.nixlore.dev>
In-Reply-To: <484881@nixpkgs.nixlore.dev>
References: <484881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484881#issuecomment-4563820858
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this package not support Python 3.12 anymore, or any other reason it's not available on Hydra/Cachix? I was trying to build `paddle2onnx` today, which only supports Python 3.12, and I had to compile this package myself.
