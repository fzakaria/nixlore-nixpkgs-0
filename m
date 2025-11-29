From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hayase: init at 6.4.38
Date: Sat, 29 Nov 2025 00:42:12 +0000
Message-ID: <465960.c3590753790@nixpkgs.nixlore.dev>
In-Reply-To: <465960@nixpkgs.nixlore.dev>
References: <465960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465960#issuecomment-3590753790
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that's totally fair. Just for reference you don't trust the publisher and build artefacts, right? Miru had quite a lot of users and I'm guessing they did switch to hayase. Hayase just kinda nuked their github stars xD.

Yeah, I personally wouldn't trust anything that comes out of https://github.com/hayase-app at this point... people who still want it are free to use the appimage via `appimage-run`, but I don't think it has a place in nixpkgs at the moment.

> But yeah as mentioned very fair. Should I close this and keep track of their build process? 

Would probably be the best thing to do I think, feel free to also ping/request me for review if you make a new PR.
