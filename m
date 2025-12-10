From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karakeep: 0.27.0 -> 0.28.0
Date: Wed, 10 Dec 2025 10:05:33 +0000
Message-ID: <460194.c3636300083@nixpkgs.nixlore.dev>
In-Reply-To: <460194@nixpkgs.nixlore.dev>
References: <460194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460194#issuecomment-3636300083
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is it tries to run `tar`, which is a source of impurity
