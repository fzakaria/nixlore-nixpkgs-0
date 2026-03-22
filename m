From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vuinputd: init at 0.3.2
Date: Sun, 22 Mar 2026 22:57:32 +0000
Message-ID: <502327.c4107155152@nixpkgs.nixlore.dev>
In-Reply-To: <502327@nixpkgs.nixlore.dev>
References: <502327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502327#issuecomment-4107155152
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(systemd service not tested, prob needs CAP_SYS_ADMIN explicitly?)

that's probably better left up to nixos module/security wrapper though, not here
