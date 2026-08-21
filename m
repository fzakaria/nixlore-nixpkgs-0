From: "sokai" <sokai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fail2ban: "sshd-filter" is outdated, which triggers (wrong) warning in "aggressive" mode
Date: Fri, 21 Aug 2026 15:14:30 +0000
Message-ID: <478454.c5371739901@nixpkgs.nixlore.dev>
In-Reply-To: <478454@nixpkgs.nixlore.dev>
References: <478454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478454#issuecomment-5371739901
X-GitHub-Login: sokai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: because I'm on _stable 26.05_ I only have `v1.1.0` (and can't test this ATM)
```bash
$ fail2ban-server --version
Fail2Ban v1.1.0

$ fail2ban-client --version
Fail2Ban v1.1.0
```
