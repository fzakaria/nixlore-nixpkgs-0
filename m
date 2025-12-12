From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diod: 1.0.24 -> 1.1.0
Date: Fri, 12 Dec 2025 15:49:59 +0000
Message-ID: <469384.c3647114633@nixpkgs.nixlore.dev>
In-Reply-To: <469384@nixpkgs.nixlore.dev>
References: <469384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469384#issuecomment-3647114633
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>couldn't get it to mount with the default settings which includes allsquash. Setting it to false and running the daemon as root allowed mounting exports, but I couldn't figure out how to do it when running as nobody. Always got error remapping user: Operation not permitted.

Is this a regression?
