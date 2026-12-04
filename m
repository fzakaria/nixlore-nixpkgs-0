From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spandsp: enable __structuredAttrs, modernize
Date: Fri, 04 Dec 2026 22:24:24 +0000
Message-ID: <597682.c7425897963@nixpkgs.nixlore.dev>
In-Reply-To: <597682@nixpkgs.nixlore.dev>
References: <597682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597682#issuecomment-7425897963
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Causes a lot of rebuilds, so might be good idea to bump the spandsp3 version from 3.0.0 in this pr too? https://github.com/freeswitch/spandsp/releases/tag/v3.1.2

EDIT: Maybe a spandsp4 is needed https://github.com/freeswitch/spandsp/commit/8f1e1646bdec99eac5fd2cd92c35563f736b9b89
