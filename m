From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: systemd-sbsign not added to PATH
Date: Thu, 02 Oct 2025 19:05:20 +0000
Message-ID: <447999.c3362579967@nixpkgs.nixlore.dev>
In-Reply-To: <447999@nixpkgs.nixlore.dev>
References: <447999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447999#issuecomment-3362579967
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not our bug. Systemd doesn't add things to bin they don't consider stable.  We don't deviate from that. Please open a bug in systemd instead.
