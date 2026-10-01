From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/iwd: iwd should load pkcs8_key_parser kernel module
Date: Thu, 01 Oct 2026 14:28:24 +0000
Message-ID: <564013.c5933533666@nixpkgs.nixlore.dev>
In-Reply-To: <564013@nixpkgs.nixlore.dev>
References: <564013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564013#issuecomment-5933533666
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

heya, if either of you have a working EAP-TLS `.8021x` file, please could you create an example on the wiki page? https://wiki.nixos.org/wiki/Iwd#eduroam

there is not that many resources on how to do this, so a working example would be appreciated.

(after enabling the module with modprobe, I'm getting `l_key_decrypt fails with ... /client.pem` which I suspect is user error)
