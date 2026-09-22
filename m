From: "idoc1923" <idoc1923@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: Nextcloud home directory not automatically created, when specified non-default `home` directory,
Date: Tue, 22 Sep 2026 16:45:18 +0000
Message-ID: <538078.c5780380196@nixpkgs.nixlore.dev>
In-Reply-To: <538078@nixpkgs.nixlore.dev>
References: <538078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538078#issuecomment-5780380196
X-GitHub-Login: idoc1923
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you declare/create the `maintenance` user? I guess my code implicitly depended on that, so it might not have been drag and drop reproducible for you
