From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: make array-bounds non-fatal for gcc 16
Date: Mon, 10 Aug 2026 03:34:43 +0000
Message-ID: <548281.c5235575555@nixpkgs.nixlore.dev>
In-Reply-To: <548281@nixpkgs.nixlore.dev>
References: <548281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548281#issuecomment-5235575555
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is no longer necessary with gcc 16.2, as the issue no longer exists. binaryen builds fine with a gcc 16 stdenv now :D
