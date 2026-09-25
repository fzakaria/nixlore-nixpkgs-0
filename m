From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Incorrect licenses
Date: Fri, 25 Sep 2026 12:07:19 +0000
Message-ID: <564638.c5832097085@nixpkgs.nixlore.dev>
In-Reply-To: <564638@nixpkgs.nixlore.dev>
References: <564638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564638#issuecomment-5832097085
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be very nice if someone dedicated their time to Vim plugins. Our updater automatically obtains a license from the GitHub API, but it cannot obtain licenses for non-GitHub plugins, especially if there is no LICENSE.md. Currently, there are 245 plugins with `lib.licenses.unfree` (total amount of plugins is 2008)
