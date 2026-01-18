From: "catuhana" <catuhana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-warp{,-headless}: fix `updateScript` shell script
Date: Sun, 18 Jan 2026 20:15:45 +0000
Message-ID: <481417.c3765701347@nixpkgs.nixlore.dev>
In-Reply-To: <481417@nixpkgs.nixlore.dev>
References: <481417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481417#issuecomment-3765701347
X-GitHub-Login: catuhana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran the update script manually and it builds and runs successfully.
```
$ ./result/bin/warp-cli -V
warp-cli 2025.10.186.0
```
