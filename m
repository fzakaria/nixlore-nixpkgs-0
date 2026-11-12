From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: now using newly added qt mirrors
Date: Thu, 12 Nov 2026 12:18:32 +0000
Message-ID: <587163.c6823404686@nixpkgs.nixlore.dev>
In-Reply-To: <587163@nixpkgs.nixlore.dev>
References: <587163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587163#issuecomment-6823404686
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They where explicitly removed [07af3c1](https://github.com/NixOS/nixpkgs/commit/07af3c17686048d1fbdfe2ef145379ac4b0df473)

Well, currently all QT packages just fail to fetch (in my region). Would it be acceptable to keep just one or two fallback?, as was done in the commit you linked
