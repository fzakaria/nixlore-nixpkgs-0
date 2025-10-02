From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redland-wayland: init at 0.1.0
Date: Thu, 02 Oct 2025 00:51:33 +0000
Message-ID: <447349.c3358641571@nixpkgs.nixlore.dev>
In-Reply-To: <447349@nixpkgs.nixlore.dev>
References: <447349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447349#issuecomment-3358641571
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

True, since GeoClue is a service, the way to depend on it would be to add a service for this package that also enables the GeoClue service. I did not think about that.
