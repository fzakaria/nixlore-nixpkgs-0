From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filmcraft: init at 0.20.1
Date: Sat, 10 Oct 2026 14:26:49 +0000
Message-ID: <571426.r5479297322@nixpkgs.nixlore.dev>
In-Reply-To: <571426@nixpkgs.nixlore.dev>
References: <571426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571426#pullrequestreview-5479297322
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This derivation need dbus in its runtime.
Otherwise I nothing happens when I try and open the filepicker (File>Open Project...).

I have tested saving and opening a project and it works after this.
ps.
I use Cosmic
