From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.awscrt: link system aws libraries
Date: Thu, 10 Dec 2026 11:22:27 +0000
Message-ID: <596784.c7584310693@nixpkgs.nixlore.dev>
In-Reply-To: <596784@nixpkgs.nixlore.dev>
References: <596784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596784#issuecomment-7584310693
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210112227.8RKgJvTz_b9NkVdRjQOm5IRUfh9D9BFQ5gYaqk7SuuE@z>

it was in conjunction with https://github.com/NixOS/nixpkgs/commit/2f269b8b143ca37d4077e1eeabb52af6117ca25f (which was missing from the merge base i tested on) which added apis not available in the versions of aws-c-* that we had
