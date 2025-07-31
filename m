From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: silently fails to launch, possibly related to audio/pipewire
Date: Thu, 31 Jul 2025 17:37:01 +0000
Message-ID: <428434.c3140821342@nixpkgs.nixlore.dev>
In-Reply-To: <428434@nixpkgs.nixlore.dev>
References: <428434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428434#issuecomment-3140821342
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As promised, I prepared a pull request to restore `unset QT_PLUGIN_PATH`: https://github.com/NixOS/nixpkgs/pull/429903
