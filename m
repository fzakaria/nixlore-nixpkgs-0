From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llama-cpp-cuda: not build on Hydra?
Date: Sat, 21 Nov 2026 15:56:08 +0000
Message-ID: <591314.c7065252098@nixpkgs.nixlore.dev>
In-Reply-To: <591314@nixpkgs.nixlore.dev>
References: <591314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591314#issuecomment-7065252098
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this because Hydra (which populates cache.nixos.org) only builds free software, and CUDA is not free software?
