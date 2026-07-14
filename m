From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncplay: fails to open media, bwrap, fseccomp have insecure permissions
Date: Tue, 14 Jul 2026 14:12:30 +0000
Message-ID: <541617.c4970159053@nixpkgs.nixlore.dev>
In-Reply-To: <541617@nixpkgs.nixlore.dev>
References: <541617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541617#issuecomment-4970159053
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no flatpak is in use here which is why this is so weird

all changes I have that could be relevant is removing setuid from a few binaries. Not the mentioned ones
