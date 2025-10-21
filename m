From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hypr{launcher,pwcenter,toolkit,wire}: init at 0.1.0
Date: Tue, 21 Oct 2025 17:00:05 +0000
Message-ID: <453264.c3427796199@nixpkgs.nixlore.dev>
In-Reply-To: <453264@nixpkgs.nixlore.dev>
References: <453264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453264#issuecomment-3427796199
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `hyprpwcenter` seem to work as it should. As for `hyprlauncher`, it opens but only list a few entries. I'm not sure if this is an upstream issue.

`hyprlauncher` searches for deskop items by default. (In my case only the Steam Games)
You can also search for unicode characters with "." and calcuate with "=" as a prefix.
