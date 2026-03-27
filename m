From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimdoc-language-server: init at 0.1.2
Date: Fri, 27 Mar 2026 21:34:59 +0000
Message-ID: <502264.c4145437053@nixpkgs.nixlore.dev>
In-Reply-To: <502264@nixpkgs.nixlore.dev>
References: <502264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502264#issuecomment-4145437053
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sorry for the ping here.

No need to apologize! :)

> is there anby way i can get these pending workflows to run to get this in?

I'm going to quote the [answer](https://github.com/NixOS/nixpkgs/pull/390851#issuecomment-2732193223) I got from @toastal when I first started contributing to Nixpkgs, since I'm no expert in the CI infrastructure here.

> Tests timeout sometimes, sometimes they aren’t relevant but tried, sometimes there are errors higher in the toolchain & the test won’t fail due to something in your changeset. If it’s not red, don’t worry about it too much. Maybe one day nixpkgs will get it fixed.
