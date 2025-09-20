From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poetry: 2.1.4 -> 2.2.0
Date: Sat, 20 Sep 2025 12:42:00 +0000
Message-ID: <442939.c3314947872@nixpkgs.nixlore.dev>
In-Reply-To: <442939@nixpkgs.nixlore.dev>
References: <442939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442939#issuecomment-3314947872
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should probably just skip the failing tests on the plugins? Looks like they assert on exact lockfile details...
