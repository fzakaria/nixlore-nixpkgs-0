From: "derjohn" <derjohn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jameica: Migration Issues with plugin "hibiscus" from 2.10 to 2.12
Date: Wed, 10 Dec 2025 14:21:01 +0000
Message-ID: <469580.c3637317917@nixpkgs.nixlore.dev>
In-Reply-To: <469580@nixpkgs.nixlore.dev>
References: <469580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469580#issuecomment-3637317917
X-GitHub-Login: derjohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As we say in Germany: "Das crazy". I assume you are on H2 DB (file), too (no mysql or so?)
I used unstable , because I am still on 25.05. I will retry later, maybe only the migration is broken and I will upgrade to 25.11.....

BTW: It's not an issue with a single bank but with the hibiscus plugin itself. It's stuck saying "Cant find the VERSION in the DB ...." (because the DB service couldnt be started).
