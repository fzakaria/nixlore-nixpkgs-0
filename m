From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-go: enable static build via CGO_ENABLED=0
Date: Mon, 17 Nov 2025 09:32:45 +0000
Message-ID: <440958.c3540791740@nixpkgs.nixlore.dev>
In-Reply-To: <440958@nixpkgs.nixlore.dev>
References: <440958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440958#issuecomment-3540791740
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt Have you been able to make sense of the build logs I posted above? Do you have any proposals on how to either fix the pkgsStatic build for "CGO_ENABLED=0", or how to approach the static build while keeping "CGO_ENABLED=1"?
