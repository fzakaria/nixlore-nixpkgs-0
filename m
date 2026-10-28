From: "silikeite" <silikeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf: Launching any JACK clients cause segmentation faults. (originally filed as pipewire)
Date: Wed, 28 Oct 2026 09:36:55 +0000
Message-ID: <579810.c6465562018@nixpkgs.nixlore.dev>
In-Reply-To: <579810@nixpkgs.nixlore.dev>
References: <579810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579810#issuecomment-6465562018
X-GitHub-Login: silikeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That suggestion did lead me to this issue though : https://github.com/NixOS/nixpkgs/issues/577387

Timeline seems to match up with where the latest working version is (last working Oct 20, patchelf update Oct 22). Issue seems to have survived https://github.com/NixOS/patchelf/pull/672 though.
