From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stuntrally: 2.7 -> 3.3, modernize, and move to by name; ogre-next: init at 3.0.0
Date: Sat, 17 Jan 2026 08:09:17 +0000
Message-ID: <445054.c3762883794@nixpkgs.nixlore.dev>
In-Reply-To: <445054@nixpkgs.nixlore.dev>
References: <445054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445054#issuecomment-3762883794
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

let's add  a desktop item

```

    [Desktop Entry]
    Type=Application
    Name=Stunt Rally 3
    Comment=Stunt Rally game with Track Editor, based on VDrift and OGRE
    Exec=stuntrally3
    Icon=stuntrally3
    Terminal=false
    Categories=Game;Racing;
```
