From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various: drop due to broken src
Date: Wed, 22 Oct 2025 12:45:21 +0000
Message-ID: <439158.c3432184927@nixpkgs.nixlore.dev>
In-Reply-To: <439158@nixpkgs.nixlore.dev>
References: <439158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439158#issuecomment-3432184927
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked hydra, it seems like most of these packages still build fine on release-25.05, I assume due to cached sources. I don't think we need to do anything more here.
