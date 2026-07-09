From: "Jack-Works" <Jack-Works@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs_24: fd tracking warnings ("opened in unmanaged mode twice") on aarch64-darwin due to libcxx 21 change
Date: Thu, 09 Jul 2026 14:11:04 +0000
Message-ID: <536039.c4925925381@nixpkgs.nixlore.dev>
In-Reply-To: <536039@nixpkgs.nixlore.dev>
References: <536039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536039#issuecomment-4925925381
X-GitHub-Login: Jack-Works
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using nodejs_26 from unstable channel, which is also affected. Do we need a patch for nodejs_26? By the way the fix for nodejs_24 is still in the staging channel, not in nixpkgs-unstable
