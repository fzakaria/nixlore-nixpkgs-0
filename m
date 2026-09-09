From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open5GS NRF nghttp2-server.c discover_handler use after free
Date: Wed, 09 Sep 2026 22:29:15 +0000
Message-ID: <521485.c5609612186@nixpkgs.nixlore.dev>
In-Reply-To: <521485@nixpkgs.nixlore.dev>
References: <521485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521485#issuecomment-5609612186
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream report open5gs/open5gs#4476 was fixed by e37a5a424, and is in v2.8.0. both nixos-unstable and nixos-26.05 are on 2.8.0 now, so i'm closing this
