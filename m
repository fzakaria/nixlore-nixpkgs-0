From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update nixos/hardware.fw-fanctrl + package fw-fanctrl
Date: Tue, 09 Jun 2026 01:11:57 +0000
Message-ID: <526318.c4655051258@nixpkgs.nixlore.dev>
In-Reply-To: <526318@nixpkgs.nixlore.dev>
References: <526318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526318#issuecomment-4655051258
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
┃ 
┃        error: A definition for option `systemd.services.fw-fanctrl-sleep.after' is not of type `list of string matching the pattern [a-zA-Z0-9@%:_.\\-]+[.](service|socket|device|m…
┃        - In `/nix/store/n0fzlnx9f8mw6xddkf3yvviz95hz499y-nixpkgs-patched/nixos/modules/hardware/fw-fanctrl.nix': "fw-fanctrl.service"
```
