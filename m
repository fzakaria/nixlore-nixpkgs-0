From: "zeshi09" <zeshi09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: 4.8.14.1 -> 4.8.14.5
Date: Fri, 20 Mar 2026 12:03:08 +0000
Message-ID: <500661.c4097547994@nixpkgs.nixlore.dev>
In-Reply-To: <500661@nixpkgs.nixlore.dev>
References: <500661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500661#issuecomment-4097547994
X-GitHub-Login: zeshi09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hello! FYI
> > In 4.8.14.1 i have a trouble with mainpage on Niri, nixos-unstable. Main page in app is black without possibilities to interact with app (connect/disconnect, choose server)
> 
> Hi. Clear the qml disk cache
> 
> ```shell
> rm -rf ~/.cache/AMNEZIA.ORG
> ```

Yeah, error is vanished, but i have black main page anyway. But thanks
