From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sahel-fonts: use installFonts
Date: Fri, 22 May 2026 23:36:48 +0000
Message-ID: <523190.r4349277121@nixpkgs.nixlore.dev>
In-Reply-To: <523190@nixpkgs.nixlore.dev>
References: <523190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523190#pullrequestreview-4349277121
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
│ -Modify: 2026-05-22 23:35:44.985735135 +0000
│ +Modify: 2026-05-22 23:36:03.444898396 +0000
│   --- result-local/share
├── +++ result-remote/share
│ │   --- result-local/share/fonts
│ ├── +++ result-remote/share/fonts
│ │ ├── file list
│ │ │ @@ -1 +1 @@
│ │ │ -sahel-fonts
│ │ │ +truetype
```

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
