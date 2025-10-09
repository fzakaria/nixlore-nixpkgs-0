From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashlabel-yxwl: use fetchurl
Date: Thu, 09 Oct 2025 14:08:46 +0000
Message-ID: <446949.c3386052064@nixpkgs.nixlore.dev>
In-Reply-To: <446949@nixpkgs.nixlore.dev>
References: <446949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446949#issuecomment-3386052064
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The destination of the redirect has reverted:

```diff
-Location: https://cdn.shopify.com/s/files/1/0771/1984/8732/files/A4_Linux_Driver_Ver1.2.1.run?v=1759030416
+Location: https://e.pcloud.link/publink/show?code=XZcYkwZR1fEBmQoxsFqwvNI7fCUQ7IisTky
```
