From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stats: fails to launch on aarch64-darwin
Date: Mon, 17 Aug 2026 13:25:48 +0000
Message-ID: <553424.c5316675974@nixpkgs.nixlore.dev>
In-Reply-To: <553424@nixpkgs.nixlore.dev>
References: <553424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553424#issuecomment-5316675974
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also to be clear, it's not a realistic security risk since the data would be difficult for an attacker to control (it's read from the SSD controller) and doesn't reach the return address so you can't use it for control flow.
