From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: add hiprt support
Date: Mon, 08 Sep 2025 08:15:06 +0000
Message-ID: <441142.c3265113513@nixpkgs.nixlore.dev>
In-Reply-To: <441142@nixpkgs.nixlore.dev>
References: <441142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441142#issuecomment-3265113513
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hiprt option can be enabled now.
But it crashes blender when I enable it and switch to the render view with cycles+gpu.
I have an RX6800xt. From what I found the 6000 series should be supported.
So I don't know what's causing it to crash yet.

Is it possible to have more verbose logging on blender?
