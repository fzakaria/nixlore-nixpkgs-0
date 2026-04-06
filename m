From: "Kladki" <Kladki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: memory leak
Date: Mon, 06 Apr 2026 10:45:23 +0000
Message-ID: <507068.c4191761840@nixpkgs.nixlore.dev>
In-Reply-To: <507068@nixpkgs.nixlore.dev>
References: <507068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507068#issuecomment-4191761840
X-GitHub-Login: Kladki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You could try using `signal-desktop-bin` from the stable branch and see if the problem persists.

Doesn't seem I can:
```
       error: 'signal-desktop-bin' has been replaced by 'signal-desktop' which is built from source
```

But I'll report the error upstream anyways.
