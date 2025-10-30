From: "simaotwx" <simaotwx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librechat: 0.7.8 -> 0.7.9
Date: Thu, 30 Oct 2025 13:59:09 +0000
Message-ID: <456966.c3468164655@nixpkgs.nixlore.dev>
In-Reply-To: <456966@nixpkgs.nixlore.dev>
References: <456966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456966#issuecomment-3468164655
X-GitHub-Login: simaotwx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac Thanks. I know that 0.8.0 has been released but I wanted to do the update process in smaller increments so that we don't have to fix everything at once (and also 0.8.0 had other issues, as you mentioned, so I decided to start with 0.7.9)

However, just in the last hour after furiously wrestling with npm I managed to get 0.8.0 to work. The npm dep fix is quite weird, but it's working now. Will submit another PR shortly.
