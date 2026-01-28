From: "Coca162" <Coca162@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.thumbfast-vanilla-osc: init at 0-unstable-2025-02-04
Date: Wed, 28 Jan 2026 00:08:33 +0000
Message-ID: <484379.c3808210672@nixpkgs.nixlore.dev>
In-Reply-To: <484379@nixpkgs.nixlore.dev>
References: <484379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484379#issuecomment-3808210672
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it is licened under MPL2.0 like the master branch?

I've sent out a issue to get some clarification https://github.com/po5/thumbfast/issues/166 at some time, but for it to be MPL2.0 licensed would most likely mean it would not be compatible with the license of the upstream LGPL2.0+ script, so I doubt it would be MPL2.0.

> The `mpv-` part shouldn't be in the package name and should match the file name.

Oh, copied `thumbfast`'s conventions and turns out its not broadly correct, whoops!
