From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_26.11_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Thu, 22 Oct 2026 04:14:21 +0000
Message-ID: <567960.c6332529602@nixpkgs.nixlore.dev>
In-Reply-To: <567960@nixpkgs.nixlore.dev>
References: <567960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567960#issuecomment-6332529602
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, https://discourse.nixos.org/t/psa-systemd-is-becoming-kernel-bound/80676 — I do not expect this to be a breaking change to systemd, but I want to put it on the radar of the release managers.
Switching to kernel bound NixOS is probably not a good idea for 26.11 unless you deem it so and it's easy to enable it "yourself" in 26.11 as opt-in.
