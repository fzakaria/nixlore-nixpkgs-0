From: "idkdontaskm3" <idkdontaskm3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mediaharbor: init at 2.1.0
Date: Fri, 07 Aug 2026 04:26:00 +0000
Message-ID: <550041.rc3733422099@nixpkgs.nixlore.dev>
In-Reply-To: <550041.rc3733353727@nixpkgs.nixlore.dev>
References: <550041@nixpkgs.nixlore.dev> <550041.rc3733353727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550041#discussion_r3733422099
X-GitHub-Login: idkdontaskm3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediaharbor/Cargo.lock b/pkgs/by-name/me/mediaharbor/Cargo.lock

should i keep the lockFIle = ./Cargo.lock or will that cause issues? I feel like keeping its correct but I would like to minimize rebuilding this package.
