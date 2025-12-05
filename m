From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.gnocchiclient: init at 7.2.0
Date: Fri, 05 Dec 2025 17:19:37 +0000
Message-ID: <466847.c3617793999@nixpkgs.nixlore.dev>
In-Reply-To: <466847@nixpkgs.nixlore.dev>
References: <466847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466847#issuecomment-3617793999
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnocchi package needs about ten Python packages added to nixpkgs.  
As it will take some time, I propose not running the most of the tests (= the one requiring spawning and connecting to a gnocchi database)  
What are you thinking about this ?
