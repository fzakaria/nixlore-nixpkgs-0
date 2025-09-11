From: "joshperry" <joshperry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fprintd: CVE-2024-37408 auth hijacking
Date: Thu, 11 Sep 2025 18:00:56 +0000
Message-ID: <442117.c3282093886@nixpkgs.nixlore.dev>
In-Reply-To: <442117@nixpkgs.nixlore.dev>
References: <442117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442117#issuecomment-3282093886
X-GitHub-Login: joshperry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took a whack at the arch mitigation though haven't tested it yet: https://github.com/joshperry/nixpkgs/commit/e256ef2283759082941ddb6dd422b7d885378db4
