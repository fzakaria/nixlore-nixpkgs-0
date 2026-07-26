From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openhomedevice: fix version
Date: Sun, 26 Jul 2026 11:19:59 +0000
Message-ID: <545894.c5083247544@nixpkgs.nixlore.dev>
In-Reply-To: <545894@nixpkgs.nixlore.dev>
References: <545894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545894#issuecomment-5083247544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is home assistant having an override for this package?

```
  python3.14-openhomedevice> substituteStream() in derivation python3.14-openhomedevice-2.2: ERROR: pattern version\ =\ \'2.2.1\'\, doesn't match anything in file 'setup.py'
```
