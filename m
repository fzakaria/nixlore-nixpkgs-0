From: "DarkKronicle" <DarkKronicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quartus-prime-lite: Questa fails to launch on x86_64-linux
Date: Wed, 03 Sep 2025 14:27:47 +0000
Message-ID: <439664.c3249499946@nixpkgs.nixlore.dev>
In-Reply-To: <439664@nixpkgs.nixlore.dev>
References: <439664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439664#issuecomment-3249499946
X-GitHub-Login: DarkKronicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same error,

```
$ vsim

Reading pref.tcl
Cannot find a usable font
** Fatal: Read failure in vlm process (0,0)
```

Coredump also seems to be identical.
