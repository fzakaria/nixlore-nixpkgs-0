From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiance-vj: init at 0.7.1
Date: Sun, 11 Jan 2026 17:06:59 +0000
Message-ID: <478461.rc2679908779@nixpkgs.nixlore.dev>
In-Reply-To: <478461@nixpkgs.nixlore.dev>
References: <478461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478461#discussion_r2679908779
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radiance-vj/Cargo.lock b/pkgs/by-name/ra/radiance-vj/Cargo.lock

Usually we try to avoid vendoring lockfiles. Did you ask upstream if they can include one?
