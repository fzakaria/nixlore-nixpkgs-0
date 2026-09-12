From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport staging-26.05] llvmPackages_{18,19,20,21,22}.libllvm: backport Darwin triple parsing; lldb: backport export trie fixes to LLDB 22 and older
Date: Sat, 12 Sep 2026 23:37:16 +0000
Message-ID: <562652.c5649434266@nixpkgs.nixlore.dev>
In-Reply-To: <562652@nixpkgs.nixlore.dev>
References: <562652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562652#issuecomment-5649434266
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
>  ./result/bin/lldb /bin/bash
(lldb) target create "/bin/bash"
Current executable set to '/bin/bash' (arm64e).
(lldb)
```
