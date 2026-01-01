From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_gst=5Fall=5F1.*_1.26.5_=E2=86=92_1.26.10?=
Date: Thu, 01 Jan 2026 21:23:35 +0000
Message-ID: <476013.c3704122768@nixpkgs.nixlore.dev>
In-Reply-To: <476013@nixpkgs.nixlore.dev>
References: <476013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476013#issuecomment-3704122768
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following @OlivierLDff 's tradition, here is the overlay to try it out. Nearly the whole world has to be rebuilt, so make sure you have enough RAM. My 32Gb machine went OOM when building firefox.
Anyway, hope the checksums/hashs are of some help for a patch.

[gstreamer-1.26.10.overlay.nix.txt](https://github.com/user-attachments/files/24403010/gstreamer-1.26.10.overlay.nix.txt)
