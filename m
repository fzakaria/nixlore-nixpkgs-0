From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: fails processing mails
Date: Tue, 26 Aug 2025 13:19:10 +0000
Message-ID: <436513.c3224151730@nixpkgs.nixlore.dev>
In-Reply-To: <436513@nixpkgs.nixlore.dev>
References: <436513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436513#issuecomment-3224151730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well....

```
 ➜ cat my.pdf
Invalid form data: form file 'index.html' is required
```

But that is definitely an upstream issue as they are processing the eml files wrong.
