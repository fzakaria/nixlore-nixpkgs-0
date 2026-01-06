From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] apache-airflow: 2.10.5 -> 3.1.6
Date: Tue, 06 Jan 2026 14:47:07 +0000
Message-ID: <434461.c3714984774@nixpkgs.nixlore.dev>
In-Reply-To: <434461@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461#issuecomment-3714984774
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream support for 2.x will end soon so we could just drop it (since it's not updated in nixpkgs anyway), though the main question whether do we have nixpkgs' users of AF. Popularity of this and the 2.x PR is near zero.
