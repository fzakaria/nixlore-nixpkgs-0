From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed-editor update to 1.0 on 25.11 stuck on CI checks
Date: Wed, 13 May 2026 14:54:13 +0000
Message-ID: <519755.c4442293862@nixpkgs.nixlore.dev>
In-Reply-To: <519755@nixpkgs.nixlore.dev>
References: <519755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519755#issuecomment-4442293862
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer zed versions require a newer major version of livekit-libwebrtc, which we won't backport.
