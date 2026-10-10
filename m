From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gridcraft: init at 0.7.0
Date: Sat, 10 Oct 2026 16:13:27 +0000
Message-ID: <572121.r5479807696@nixpkgs.nixlore.dev>
In-Reply-To: <572121@nixpkgs.nixlore.dev>
References: <572121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572121#pullrequestreview-5479807696
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This derivation need dbus in its runtime.
Otherwise I nothing happens when I try and open the filepicker (File>Open).

I have tested saving and opening a project and it works after this.
ps.
I use Cosmic
