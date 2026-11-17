From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-server: harden systemd service
Date: Tue, 17 Nov 2026 02:47:54 +0000
Message-ID: <588729.c6936464531@nixpkgs.nixlore.dev>
In-Reply-To: <588729@nixpkgs.nixlore.dev>
References: <588729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588729#issuecomment-6936464531
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for making nixos more secure. I just had a cve with plex via [plex2shell](https://www.sonicwall.com/blog/plex2shell-plex-media-server-exploit-chain-ssrf-to-arbitrary-code-execution) so this work really is impactful. Imagine if I had plex running as root instead of in a sandbox!
