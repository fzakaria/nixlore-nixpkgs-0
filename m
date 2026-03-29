From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs: bump elisp packages
Date: Sun, 29 Mar 2026 06:47:51 +0000
Message-ID: <502084.c4149575036@nixpkgs.nixlore.dev>
In-Reply-To: <502084@nixpkgs.nixlore.dev>
References: <502084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502084#issuecomment-4149575036
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arunisaac  TIL thunk.el and `thunk-let` indeed looks better.  Let's push it!

---

My self-hosted postfix failed to deliver my last email (the one attaching my patch) to you.  It showed this error, kept retrying.  After a few days, my postfix eventually gave up.

```
warning: DNSSEC status lookup error for mail.systemreboot.net: Host or domain name not found. Name service error for name=mail.systemreboot.net type=CNAME: Host not found, try again
```

After I got notified by postfix about this, I re-sent the email and it got sent correctly.

My latest email reply has the same issue, according to my postfix log.  So I sent this GitHub message.
