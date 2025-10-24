From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [staging-next] Qt 6.10
Date: Fri, 24 Oct 2025 00:25:34 +0000
Message-ID: <449572.c3440055813@nixpkgs.nixlore.dev>
In-Reply-To: <449572@nixpkgs.nixlore.dev>
References: <449572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449572#issuecomment-3440055813
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

withWayland logic might be incorrect for darwin. https://github.com/NixOS/nixpkgs/issues/455059
