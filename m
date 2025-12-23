From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pretalx: 2025.2.1 -> 2025.2.2
Date: Tue, 23 Dec 2025 06:20:51 +0000
Message-ID: <468260.c3685313094@nixpkgs.nixlore.dev>
In-Reply-To: <468260@nixpkgs.nixlore.dev>
References: <468260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468260#issuecomment-3685313094
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, I really appreciate this, especially because pretalx 2025.1.0 is broken in that `pretalx-manage init` fails with `django.urls.exceptions.NoReverseMatch: Reverse for 'organiser.teams.view' not found` (see https://github.com/pretalx/pretalx-docker/pull/86). I am recording this here because googling didn't seem to give good matches.
