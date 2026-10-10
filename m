From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deckcraft: init at 0.6.1
Date: Sat, 10 Oct 2026 16:49:21 +0000
Message-ID: <572122.r5479930296@nixpkgs.nixlore.dev>
In-Reply-To: <572122@nixpkgs.nixlore.dev>
References: <572122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572122#pullrequestreview-5479930296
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
