From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etlegacy-unwrapped: cleanup, remove obsolete things, restore `fakeGit`
Date: Tue, 30 Sep 2025 07:57:09 +0000
Message-ID: <445740.c3350495312@nixpkgs.nixlore.dev>
In-Reply-To: <445740@nixpkgs.nixlore.dev>
References: <445740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445740#issuecomment-3350495312
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, just had a thought. If you've never played the 32-bit version of ETL, do you have this in your NixOS config somewhere?

```
  hardware.graphics.enable32Bit = true;
```
