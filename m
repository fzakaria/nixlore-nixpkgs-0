From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: revert removal and update to latest version
Date: Sun, 05 Oct 2025 14:37:35 +0000
Message-ID: <444821.c3369101896@nixpkgs.nixlore.dev>
In-Reply-To: <444821@nixpkgs.nixlore.dev>
References: <444821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444821#issuecomment-3369101896
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and updated duckstation to tag v0.1-9669 given the new SDL3 3.2.22 bump and also modified the update script to match the new version (the pinned revisions for the vendored libraries are located in a different part of the project).
