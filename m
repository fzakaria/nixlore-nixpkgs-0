From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] blender: 5.2.3 -> 5.3.1
Date: Mon, 30 Nov 2026 02:09:41 +0000
Message-ID: <583448.c7266758509@nixpkgs.nixlore.dev>
In-Reply-To: <583448@nixpkgs.nixlore.dev>
References: <583448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583448#issuecomment-7266758509
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slightly off-topic, just a quick note in case anyone else tried it, the new nvidia DLSS 4.5 ray reconstruction denoiser introduced in blender 5.3 (this PR) doesn't seem to work on NixOS, there is probably some patch needed for blender or nvidia DLSS library to make it work
