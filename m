From: "Keksgesicht" <Keksgesicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copyq: add dependency to fix clipboard saving on wayland
Date: Tue, 16 Dec 2025 18:52:33 +0000
Message-ID: <471405.c3661937419@nixpkgs.nixlore.dev>
In-Reply-To: <471405@nixpkgs.nixlore.dev>
References: <471405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471405#issuecomment-3661937419
X-GitHub-Login: Keksgesicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I am a little bit confused. This morning I tried again updating to the latest nixpkgs version (Plasma version) and the issue happened again. But now after removing this change it still works. Thus, this might not be necessary and only a reboot was required, but I did this the last few times I tried updating to the latest nixpkgs (Plasma version) and it did not help. I test this on another system and maybe close this PR.
