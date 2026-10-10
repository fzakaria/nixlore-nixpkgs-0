From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadcraft: init at 0.6.2
Date: Sat, 10 Oct 2026 15:28:55 +0000
Message-ID: <572118.r5479593221@nixpkgs.nixlore.dev>
In-Reply-To: <572118@nixpkgs.nixlore.dev>
References: <572118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572118#pullrequestreview-5479593221
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This derivation need dbus in its runtime.
Otherwise I nothing happens when I try and open the filepicker (File>Open...).

I have tested saving and opening a project and it works after this.
ps.
I use Cosmic
