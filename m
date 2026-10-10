From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] effectcraft: init at 0.26.0
Date: Sat, 10 Oct 2026 15:35:05 +0000
Message-ID: <571432.r5479610048@nixpkgs.nixlore.dev>
In-Reply-To: <571432@nixpkgs.nixlore.dev>
References: <571432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571432#pullrequestreview-5479610048
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This derivation need dbus in its runtime.
Otherwise I nothing happens when I try and open the filepicker (File>Open Project...).

I have tested saving and opening a project and it works after this.
ps.
I use Cosmic
