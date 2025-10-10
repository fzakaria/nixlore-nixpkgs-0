From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden-desktop: KDF config is required
Date: Fri, 10 Oct 2025 20:21:05 +0000
Message-ID: <449803.c3392207218@nixpkgs.nixlore.dev>
In-Reply-To: <449803@nixpkgs.nixlore.dev>
References: <449803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449803#issuecomment-3392207218
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue seems to be related to the client-server connection rather than nixpkgs packaging. The same problem shows up with other self-hosted Bitwarden/Vaultwarden instances:
- https://github.com/bitwarden/clients/issues/13966
- https://github.com/flathub/com.bitwarden.desktop/issues/262
- https://github.com/dani-garcia/vaultwarden/discussions/5964
