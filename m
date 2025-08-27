From: "archessmn" <archessmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consul-alerts: fix meta description
Date: Wed, 27 Aug 2025 14:26:54 +0000
Message-ID: <437476.c3228433179@nixpkgs.nixlore.dev>
In-Reply-To: <437476@nixpkgs.nixlore.dev>
References: <437476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437476#issuecomment-3228433179
X-GitHub-Login: archessmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fusiondog/consul-alerts has only had a single feature added since its creation from what I can see, and that feature is broken (incorrectly named files, multiple syntax errors) and doesn't appear to have been reviewed.

I do not currently use either fork and only stumbled across the meta error when checking if the original was available on nixpkgs, but my opinion in this case is to stick with the original fork as it still works and builds properly.
