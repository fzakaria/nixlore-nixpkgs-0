From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf: Launching any JACK clients cause segmentation faults. (originally filed as pipewire)
Date: Tue, 03 Nov 2026 15:44:32 +0000
Message-ID: <579810.c6608273571@nixpkgs.nixlore.dev>
In-Reply-To: <579810@nixpkgs.nixlore.dev>
References: <579810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579810#issuecomment-6608273571
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed by revert in staging-next and in 0.19.3 https://github.com/NixOS/nixpkgs/issues/577387#issuecomment-6541348097, if it will be an issue after that please reopen
