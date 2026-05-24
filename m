From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udev-gothic-nf: use installFonts
Date: Sun, 24 May 2026 20:03:35 +0000
Message-ID: <523744.c4529818963@nixpkgs.nixlore.dev>
In-Reply-To: <523744@nixpkgs.nixlore.dev>
References: <523744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523744#issuecomment-4529818963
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
│    Size: 64        	Blocks: 8          IO Block: 4096   symbolic link
│  Device: 259,3	Access: (0777/lrwxrwxrwx)  Uid: ( 1000/sigmanificient)   Gid: (  100/   users)
│  
│ -Modify: 2026-05-24 20:02:17.278524957 +0000
│ +Modify: 2026-05-24 20:02:46.540577634 +0000
│   --- result-local/share
├── +++ result-remote/share
│ │   --- result-local/share/fonts
│ ├── +++ result-remote/share/fonts
│ │ ├── file list
│ │ │ @@ -1 +1 @@
│ │ │ -udev-gothic-nf
│ │ │ +truetype
```
