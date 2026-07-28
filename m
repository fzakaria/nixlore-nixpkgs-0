From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: disable NCCL per default as it fails to compile since the last update
Date: Tue, 28 Jul 2026 22:15:10 +0000
Message-ID: <546053.c5110242416@nixpkgs.nixlore.dev>
In-Reply-To: <546053@nixpkgs.nixlore.dev>
References: <546053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546053#issuecomment-5110242416
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does naively patching out the include fix compilation?
