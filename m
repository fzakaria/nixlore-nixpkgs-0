From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Unstable "Switch Inhibitor" Failure
Date: Tue, 06 Jan 2026 18:01:15 +0000
Message-ID: <477507.c3715725599@nixpkgs.nixlore.dev>
In-Reply-To: <477507@nixpkgs.nixlore.dev>
References: <477507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477507#issuecomment-3715725599
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next unstable bump will fix this, for now you can either do `nixos-rebuild boot` and reboot, or use the env var mentioned in the error message.
