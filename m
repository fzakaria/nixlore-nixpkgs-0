From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bottles: missing icon in desktop environment
Date: Tue, 23 Dec 2025 20:37:23 +0000
Message-ID: <473275.c3687907164@nixpkgs.nixlore.dev>
In-Reply-To: <473275@nixpkgs.nixlore.dev>
References: <473275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473275#issuecomment-3687907164
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have another PC with the exact same NixOS config where the icon works. So that tells me it must be due to some impurity/state left in my $HOME or something. One thing I do remember is that on the "broken" PC I did have bottles installed with flatpak before. I don't remember whether the icon worked back then or not, or if this the icon worked on NixOS 25.05. But now there's at least two data points where the icon works, so closing this.
