From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easylpac: init at 0.8.0.2
Date: Sat, 18 Apr 2026 17:25:11 +0000
Message-ID: <511079.c4274213946@nixpkgs.nixlore.dev>
In-Reply-To: <511079@nixpkgs.nixlore.dev>
References: <511079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511079#issuecomment-4274213946
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do note, for the application (or rather the core lapc tool) to work properly via MBIM, ModemManager needs to be temporarily stopped to release control of the modem.
