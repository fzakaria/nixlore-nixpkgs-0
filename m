From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] findent: init at 4.3.6, ford: init at 7.0.13
Date: Fri, 27 Mar 2026 09:55:24 +0000
Message-ID: <503674.c4141473294@nixpkgs.nixlore.dev>
In-Reply-To: <503674@nixpkgs.nixlore.dev>
References: <503674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503674#issuecomment-4141473294
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > checking whether the C compiler works... no
       > configure: error: in `/build/findent-4.3.6':
       > configure: error: C compiler cannot create executables
       > See `config.log' for more details
       For full logs, run:
```
Yeah I guess I'm not dealing with compiler detection ... I will restrict the platform.
