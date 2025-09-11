From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluebubbles: pulling non-free dependencies without warning
Date: Thu, 11 Sep 2025 21:29:49 +0000
Message-ID: <441250.c3282700734@nixpkgs.nixlore.dev>
In-Reply-To: <441250@nixpkgs.nixlore.dev>
References: <441250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441250#issuecomment-3282700734
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am guessing `sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];` along with a license change to unfree.
