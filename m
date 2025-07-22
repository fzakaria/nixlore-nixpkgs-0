From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport 25.05]: haxor-news: unstable-2020-10-20 -> unstable-2022-04-22
Date: Tue, 22 Jul 2025 09:30:26 +0000
Message-ID: <427397.c3101865669@nixpkgs.nixlore.dev>
In-Reply-To: <427397@nixpkgs.nixlore.dev>
References: <427397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427397#issuecomment-3101865669
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am insecure about this bit

```
-   format = "setuptools";
++  format = "setuptools";
```

in the diff :eyes: 

Should I remove that line?
