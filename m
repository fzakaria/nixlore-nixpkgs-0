From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: mark as insecure due to accepting eMudhra TLS certs
Date: Mon, 09 Nov 2026 08:03:31 +0000
Message-ID: <584791.c6735176013@nixpkgs.nixlore.dev>
In-Reply-To: <584791@nixpkgs.nixlore.dev>
References: <584791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584791#issuecomment-6735176013
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you testing with `--temp-basedir/-T`? What do you get with
```
curl https://dv-g3b-emudhra.we-have-a-problem.com/
```
instead?
