From: "purpleidea" <purpleidea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mgmt: unstable-2022-10-24 -> 1.0.1
Date: Wed, 29 Oct 2025 01:58:48 +0000
Message-ID: <453987.c3459318297@nixpkgs.nixlore.dev>
In-Reply-To: <453987@nixpkgs.nixlore.dev>
References: <453987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453987#issuecomment-3459318297
X-GitHub-Login: purpleidea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> http_server_ui/main.wasm

Make sure you're running `make` or `make build` which causes this to build. Without it mgmt won't compile because you didn't build it.
