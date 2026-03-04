From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: replace postBootCommands by a systemd service
Date: Wed, 04 Mar 2026 17:39:11 +0000
Message-ID: <490967.c3999098769@nixpkgs.nixlore.dev>
In-Reply-To: <490967@nixpkgs.nixlore.dev>
References: <490967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490967#issuecomment-3999098769
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow, this broke `nixosTests.containers-imperative` (and other similar tests).
