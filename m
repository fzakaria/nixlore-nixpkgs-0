From: "GerardPolloRebozado" <GerardPolloRebozado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fluffychat: 'An error occured while init the app'
Date: Sun, 06 Dec 2026 15:05:42 +0000
Message-ID: <597177.c7459553721@nixpkgs.nixlore.dev>
In-Reply-To: <597177@nixpkgs.nixlore.dev>
References: <597177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597177#issuecomment-7459553721
X-GitHub-Login: GerardPolloRebozado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I have the same issue, I'm not sure if this helps but before the update I was using this nixpkgs hash on my flake:
```json
      "locked": {
        "lastModified": 1795234589,
        "narHash": "sha256-f/VVvxf5RsQgWVhUtefoca5ktVg0DA2bnkMOcmSnozo=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "2786a2a72088ecf32aea5b3ec52099e6a7cff78f",
        "type": "github"
      },
```
According to AI that hash corresponds to version `2.11.3` and after the update im using `2.11.5`
