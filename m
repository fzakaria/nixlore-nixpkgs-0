From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: disable tests that fail on Darwin
Date: Wed, 15 Oct 2025 22:18:42 +0000
Message-ID: <452044.c3408511063@nixpkgs.nixlore.dev>
In-Reply-To: <452044@nixpkgs.nixlore.dev>
References: <452044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452044#issuecomment-3408511063
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-darwin is losing relevance every day. I'm all for just keeping it as a best-effort derivation at this point. I don't even have a real x86_64-darwin machine to test on; at best I can use rosetta.
