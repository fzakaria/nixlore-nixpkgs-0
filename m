From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lepton: fix build with cmake 4
Date: Mon, 29 Jun 2026 17:07:55 +0000
Message-ID: <536728.c4835119740@nixpkgs.nixlore.dev>
In-Reply-To: <536728@nixpkgs.nixlore.dev>
References: <536728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536728#issuecomment-4835119740
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream [project is archived](https://github.com/dropbox/lepton). It would probably be better to drop this package instead, because it will not receive any updates (including security fixes, like written in the archival message). It currently already has a known vulnerability.

@artemist what do you think?
