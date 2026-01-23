From: "blm768" <blm768@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: fix configuration path
Date: Fri, 23 Jan 2026 21:56:18 +0000
Message-ID: <451426.c3792680516@nixpkgs.nixlore.dev>
In-Reply-To: <451426@nixpkgs.nixlore.dev>
References: <451426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451426#issuecomment-3792680516
X-GitHub-Login: blm768
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this in favor of #483195, which only affects the NixOS module rather than trying to shoehorn a NixOS-specific fix into the package (which may theoretically be used on non-NixOS platforms).
