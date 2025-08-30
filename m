From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: qt6.qtvirtualkeyboard
Date: Sat, 30 Aug 2025 11:55:33 +0000
Message-ID: <436698.c3239214885@nixpkgs.nixlore.dev>
In-Reply-To: <436698@nixpkgs.nixlore.dev>
References: <436698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436698#issuecomment-3239214885
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qtvirtualkeyboard depends on qtdeclarative, so perhaps we should look at  #384761 first after all.
