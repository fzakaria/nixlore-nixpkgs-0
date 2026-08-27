From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skillspector,python3Packages.skillspector: init at 2.10.0
Date: Thu, 27 Aug 2026 14:14:43 +0000
Message-ID: <542554.c5440421774@nixpkgs.nixlore.dev>
In-Reply-To: <542554@nixpkgs.nixlore.dev>
References: <542554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542554#issuecomment-5440421774
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually latest release drops the hard requirement for the langchain-cli dependency which removes langchain-runtime-inmem from the graph and no longer locks skillspector behind unfree
