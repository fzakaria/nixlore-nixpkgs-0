From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.yarl: bump hash in response to minor upstream changes
Date: Wed, 01 Apr 2026 07:28:43 +0000
Message-ID: <498115.c4168112565@nixpkgs.nixlore.dev>
In-Reply-To: <498115@nixpkgs.nixlore.dev>
References: <498115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498115#issuecomment-4168112565
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you explain why this needs to target staging? Why would it cause rebuilds in the first place? If the code does not change, changing outputs are unexpected, no?
