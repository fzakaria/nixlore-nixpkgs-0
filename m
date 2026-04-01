From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian: Appears as "electron" After Launch
Date: Wed, 01 Apr 2026 03:28:50 +0000
Message-ID: <505078.c4167173072@nixpkgs.nixlore.dev>
In-Reply-To: <505078@nixpkgs.nixlore.dev>
References: <505078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505078#issuecomment-4167173072
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/505535 I can observe:

```
desktopFile: obsidian
resourceClass: obsidian
resourceName: electron
```

The icon and title are now correct.
