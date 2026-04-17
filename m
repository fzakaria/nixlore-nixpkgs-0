From: "Ilosariph" <Ilosariph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.sshfs: init at 2.0.0-unstable-2026-04-15
Date: Fri, 17 Apr 2026 06:27:23 +0000
Message-ID: <510422.c4265905069@nixpkgs.nixlore.dev>
In-Reply-To: <510422@nixpkgs.nixlore.dev>
References: <510422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510422#issuecomment-4265905069
X-GitHub-Login: Ilosariph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (I am not 100% sure on the title because of the `unstable` part).

According to the [readme](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning) that is correct for non release versions (we can't use v2.0.0, the commit I'm using has a fix that eliminates the need for a setup call in yazis init.lua).
