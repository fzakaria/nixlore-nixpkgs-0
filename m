From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: Steam fails to launch
Date: Sat, 18 Oct 2025 10:28:12 +0000
Message-ID: <428938.c3418186879@nixpkgs.nixlore.dev>
In-Reply-To: <428938@nixpkgs.nixlore.dev>
References: <428938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428938#issuecomment-3418186879
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's only the bootstrap script that changes, the client itself is always fetched from Valve directly and kept auto-updated.
