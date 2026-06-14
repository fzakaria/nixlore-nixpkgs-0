From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: backintime*: Missing NixOS maintainer contact
Date: Sun, 14 Jun 2026 19:24:48 +0000
Message-ID: <531574.c4702800129@nixpkgs.nixlore.dev>
In-Reply-To: <531574@nixpkgs.nixlore.dev>
References: <531574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531574#issuecomment-4702800129
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe a comment in the package files could point to that. Or the system could be changed and the contact info could stay in the package file.
>
> It is IMHO not a user and upstream maintainer friendly solution currently.

We don't really want to duplicate the contact info or a generic "look at this file for maintainer info" comment across all files. Instead, I'd suggest using https://search.nixos.org to find packages, and if you open up the information dropdown under a package, it will show the nixpkgs maintainers for that package.(see bottom of the screenshot)

https://github.com/user-attachments/assets/a31df7a8-b5ab-47fc-ad50-5fcead7f4a06
