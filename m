From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 3.3.6 -> 3.4.0
Date: Tue, 10 Nov 2026 23:36:08 +0000
Message-ID: <586324.r5851196797@nixpkgs.nixlore.dev>
In-Reply-To: <586324@nixpkgs.nixlore.dev>
References: <586324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586324#pullrequestreview-5851196797
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/immich-app/immich/blob/v3.4.0/machine-learning/pyproject.toml#L77

The `immich-model` rev also needs to be updated :(
We should make an update script or some other way of catching this (e.g., an assert?)
