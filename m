From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.35.2 -> 5.4.1
Date: Thu, 17 Sep 2026 11:10:37 +0000
Message-ID: <539076.c5713376261@nixpkgs.nixlore.dev>
In-Reply-To: <539076@nixpkgs.nixlore.dev>
References: <539076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539076#issuecomment-5713376261
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed. The config file may significantly reduce the acme module complexity, but it would be an equally significant change to the module's options and existing configuration of certs, probably requiring more migration logic. Definitely should be discussed in a new issue
