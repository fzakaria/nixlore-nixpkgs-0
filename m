From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnutar: enable strictDeps, cleanup
Date: Thu, 26 Mar 2026 14:09:51 +0000
Message-ID: <503199.c4135186866@nixpkgs.nixlore.dev>
In-Reply-To: <503199@nixpkgs.nixlore.dev>
References: <503199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503199#issuecomment-4135186866
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just need to do some testing (or have a report from another person on the stdenv) that tar remains in the stdenv with this line removed. When Tristan approved it, I realized I hadn't actually put a blocking question up that I needed answered, so that's why I landed the ❌.
