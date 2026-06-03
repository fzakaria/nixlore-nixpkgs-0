From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dosis: use installFonts
Date: Wed, 03 Jun 2026 23:22:22 +0000
Message-ID: <527776.r4423490947@nixpkgs.nixlore.dev>
In-Reply-To: <527776@nixpkgs.nixlore.dev>
References: <527776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527776#pullrequestreview-4423490947
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/sb5mip6ns6ggi45x254rs990jpz8npi2-dosis-1.007
--- result-local
+++ result-remote
├── stat {}
│ @@ -1,7 +1,7 @@
│  
│    Size: 55        	Blocks: 0          IO Block: 4096   symbolic link
│  Device: 259,3	Access: (0777/lrwxrwxrwx)  Uid: ( 1000/sigmanificient)   Gid: (  100/   users)
│  
│ -Modify: 2026-06-03 23:21:52.881063882 +0000
│ +Modify: 2026-06-03 23:22:07.794646742 +0000
│   --- result-local/share
├── +++ result-remote/share
│ │   --- result-local/share/fonts
│ ├── +++ result-remote/share/fonts
│ │ ├── file list
│ │ │ @@ -1 +1,2 @@
│ │ │ -opentype
│ │ │ +opentype
│ │ │ +truetype
```
