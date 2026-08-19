From: "uwu-420" <uwu-420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [26.05] opencloud: 7.2.0 -> 7.2.3, opencloud.web: 7.2.0 -> 7.1.4
Date: Wed, 19 Aug 2026 05:20:55 +0000
Message-ID: <553618.c5337871860@nixpkgs.nixlore.dev>
In-Reply-To: <553618@nixpkgs.nixlore.dev>
References: <553618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553618#issuecomment-5337871860
X-GitHub-Login: uwu-420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deadbaed Yes. OpenCloud 7.2.3 pins web 7.1.4 from `stable-7.1`, while OpenCloud 7.3.0 is the first release that pins web 7.2.0. I have aligned the package and rerun the OpenCloud NixOS test.
