From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darktable: dependency libsoup-2.4 insecure
Date: Sun, 10 Aug 2025 18:00:53 +0000
Message-ID: <432583.c3172799482@nixpkgs.nixlore.dev>
In-Reply-To: <432583@nixpkgs.nixlore.dev>
References: <432583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432583#issuecomment-3172799482
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

osm-gps-map was ported to libsoup 3 here https://github.com/nzjrs/osm-gps-map/pull/99, the last osm-gps-map release was in 2021, I find it reasonable to move osm-gps-map to an unstable release if there are no tags after this date.
