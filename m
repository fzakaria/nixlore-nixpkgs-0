From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.qtmultimedia: patch for pipewire and other
Date: Fri, 20 Feb 2026 08:41:07 +0000
Message-ID: <490318.c3932443284@nixpkgs.nixlore.dev>
In-Reply-To: <490318@nixpkgs.nixlore.dev>
References: <490318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490318#issuecomment-3932443284
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't think we need the ffmpeg stuff at all, we're using the gstreamer backend as recommended upstream. I'm not sure what Pipewire is used for here.
