From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/lk-jwt-service:_update_configuration_opti?= =?utf-8?q?ons_to_align_with_upst=E2=80=A6?=
Date: Tue, 04 Aug 2026 03:05:37 +0000
Message-ID: <548367.c5174126708@nixpkgs.nixlore.dev>
In-Reply-To: <548367@nixpkgs.nixlore.dev>
References: <548367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548367#issuecomment-5174126708
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I'm not against it, it would be nice to just allow environment variables. I did like the `LoadCredentials`, but eh. I quite like it this way, it means less changes to the modules on updates, and makes it more flexible.
