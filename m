From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot{,_pigeonhole}: 2.4.4 -> 2.4.5
Date: Sat, 29 Aug 2026 07:06:33 +0000
Message-ID: <557474.c5460971048@nixpkgs.nixlore.dev>
In-Reply-To: <557474@nixpkgs.nixlore.dev>
References: <557474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557474#issuecomment-5460971048
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was just (actually, it wasn't 'just' posted, I only noticed it 'just now') posted on the dovecot mailing list:

> Due to logistics mistake, the pigeonhole tarball was reuploaded now to include man pages that had dropped out by mistake. No code changes or git changes sneaked in.

though I'm fairly certain that this reupload happened before I made this PR:

```
dovecot-pigeonhole-2.4.5.tar.gz                    28-Aug-2026 15:48             2127811
dovecot-pigeonhole-2.4.5.tar.gz.sig                28-Aug-2026 15:48                 228
```

(https://pigeonhole.dovecot.org/releases/2.4/)

so we should be good here
