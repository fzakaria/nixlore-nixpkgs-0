From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samim-fonts: use installFonts
Date: Sun, 14 Jun 2026 23:21:19 +0000
Message-ID: <531796.c4703400439@nixpkgs.nixlore.dev>
In-Reply-To: <531796@nixpkgs.nixlore.dev>
References: <531796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531796#issuecomment-4703400439
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
--- result-local
+++ result-remote
├── stat {}
│ @@ -1,7 +1,7 @@
│  
│    Size: 61        	Blocks: 8          IO Block: 4096   symbolic link
│  Device: 259,3	Access: (0777/lrwxrwxrwx)  Uid: ( 1000/sigmanificient)   Gid: (  100/   users)
│  
│ -Modify: 2026-06-14 23:04:54.989348676 +0000
│ +Modify: 2026-06-14 23:05:12.419986033 +0000
│   --- result-local/share
├── +++ result-remote/share
│ │   --- result-local/share/fonts
│ ├── +++ result-remote/share/fonts
│ │ ├── file list
│ │ │ @@ -1 +1 @@
│ │ │ -samim-fonts
│ │ │ +truetype
```
