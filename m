From: "ggirol-rc" <ggirol-rc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: don't build with sanitizer on
Date: Tue, 11 Aug 2026 14:39:28 +0000
Message-ID: <546987.c5254647283@nixpkgs.nixlore.dev>
In-Reply-To: <546987@nixpkgs.nixlore.dev>
References: <546987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546987#issuecomment-5254647283
X-GitHub-Login: ggirol-rc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now reported upstream https://qt-project.atlassian.net/browse/QTBUG-149053 but I would rather not wait for a fix from upstream to remove the crash. Can we merge this in the meantime?
