From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fragment-mono: use installFonts
Date: Fri, 22 May 2026 22:51:27 +0000
Message-ID: <523184.c4523195824@nixpkgs.nixlore.dev>
In-Reply-To: <523184@nixpkgs.nixlore.dev>
References: <523184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523184#issuecomment-4523195824
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/nbc8wpvvh4j00p9xdmwyvp5c5mw06ngm-fragment-mono-1.21
--- result-local
+++ result-remote
├── stat {}
│ @@ -1,7 +1,7 @@
│  
│    Size: 62        	Blocks: 8          IO Block: 4096   symbolic link
│  Device: 259,3	Access: (0777/lrwxrwxrwx)  Uid: ( 1000/sigmanificient)   Gid: (  100/   users)
│  
│ -Modify: 2026-05-22 22:51:13.687515220 +0000
│ +Modify: 2026-05-22 22:51:14.177296334 +0000
│   --- result-local/share
├── +++ result-remote/share
│ │   --- result-local/share/fonts
│ ├── +++ result-remote/share/fonts
│ │ ├── file list
│ │ │ @@ -1 +1,2 @@
│ │ │ +opentype
│ │ │  truetype
```
