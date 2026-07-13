From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] domoticz: 2024.7 ->2026.2-unstable-2026-07-09 + add lenny as maintainer
Date: Mon, 13 Jul 2026 16:12:40 +0000
Message-ID: <539060.c4960061641@nixpkgs.nixlore.dev>
In-Reply-To: <539060@nixpkgs.nixlore.dev>
References: <539060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539060#issuecomment-4960061641
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
source> Submodule 'extern/jsoncpp' (https://github.com/open-source-parsers/jsoncpp.git) registered for path 'extern/jsoncpp'
source> Submodule 'extern/jwtcpp' (https://github.com/Thalhammer/jwt-cpp) registered for path 'extern/jwtcpp'
source> Submodule 'extern/libwebem' (https://github.com/domoticz/libwebem.git) registered for path 'extern/libwebem'
source> Submodule 'minizip' (https://github.com/domoticz/minizip.git) registered for path 'extern/minizip'
source> Submodule 'extern/sqlite-amalgamation' (https://github.com/algoritnl/sqlite-amalgamation.git) registered for path 'extern/sqlite-amalgamation'
source> Cloning into '/nix/store/mm4d7s600xd2bhb4wglq9sppnr0dqxwg-source/extern/jsoncpp'...
source> remote: Enumerating objects: 282, done.
source> remote: Counting objects: 100% (282/282), done.
source> remote: Compressing objects: 100% (160/160), done.
source> remote: Total 282 (delta 10), reused 215 (delta 3), pack-reused 0 (from 0)
source> Receiving objects: 100% (282/282), 199.61 KiB | 2.22 MiB/s, done.
source> Resolving deltas: 100% (10/10), done.
source> Cloning into '/nix/store/mm4d7s600xd2bhb4wglq9sppnr0dqxwg-source/extern/sqlite-amalgamation'...
source> fatal: could not read Username for 'https://github.com': No such device or address
source> fatal: clone of 'https://github.com/algoritnl/sqlite-amalgamation.git' into submodule path '/nix/store/mm4d7s600xd2bhb4wglq9sppnr0dqxwg-source/extern/sqlite-amalgamation' failed
source> Failed to clone 'extern/sqlite-amalgamation'. Retry scheduled
```

seems https://github.com/algoritnl/sqlite-amalgamation is gone
