From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wireguard-networkd: `privateKeyFile` changes to secret file not reflected on update
Date: Tue, 18 Nov 2025 10:02:12 +0000
Message-ID: <462637.c3546612915@nixpkgs.nixlore.dev>
In-Reply-To: <462637@nixpkgs.nixlore.dev>
References: <462637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462637#issuecomment-3546612915
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restarting `systemd-networkd.service` indeed seems to process the change.
I'll use that then. Thank you for your response!
