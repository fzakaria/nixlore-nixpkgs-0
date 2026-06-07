From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quinze: use installFonts
Date: Sun, 07 Jun 2026 21:56:03 +0000
Message-ID: <529233.r4445886561@nixpkgs.nixlore.dev>
In-Reply-To: <529233@nixpkgs.nixlore.dev>
References: <529233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529233#pullrequestreview-4445886561
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
--- result-local
+++ result-remote
├── stat {}
│ @@ -1,7 +1,7 @@
│  
│    Size: 61        	Blocks: 8          IO Block: 4096   symbolic link
│  Device: 259,3	Access: (0777/lrwxrwxrwx)  Uid: ( 1000/sigmanificient)   Gid: (  100/   users)
│  
│ -Modify: 2026-06-07 21:55:22.947034731 +0000
│ +Modify: 2026-06-07 21:55:37.749563824 +0000
│   --- result-local/share
├── +++ result-remote/share
│ │   --- result-local/share/fonts
│ ├── +++ result-remote/share/fonts
│ │ ├── file list
│ │ │ @@ -1 +1,2 @@
│ │ │ +misc
│ │ │  truetype
```

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
