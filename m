From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opensearch-py: replace orphaned commit by a commit merged in upstream
Date: Sun, 31 Aug 2025 12:41:34 +0000
Message-ID: <438861.c3240118907@nixpkgs.nixlore.dev>
In-Reply-To: <438861@nixpkgs.nixlore.dev>
References: <438861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438861#issuecomment-3240118907
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please at least try to build the package before submitting a PR. 

As per Ofborg this patch fails to apply, I think vendoring this particular commit will suffice. 
https://github.com/opensearch-project/opensearch-py/commit/2f9eeaad3f7bd38518b23a59659ccf02fff19577
