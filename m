From: "k-rodgers" <k-rodgers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $HOME set to / when moving from 25.05 channel to 25.11
Date: Fri, 23 Jan 2026 17:01:23 +0000
Message-ID: <481635.c3791275601@nixpkgs.nixlore.dev>
In-Reply-To: <481635@nixpkgs.nixlore.dev>
References: <481635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481635#issuecomment-3791275601
X-GitHub-Login: k-rodgers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did that and didn't see much, unfortunately. I started disabling things, and it turns out that enabling `ntfy-sh` was what was causing the issue. So I'll close this, and open another issue for that.

Thanks @eclairevoyant for your time and help!
