From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/by-name: fix typos
Date: Wed, 05 Aug 2026 04:34:26 +0000
Message-ID: <549386.patch.5506449838d5@nixpkgs.nixlore.dev>
In-Reply-To: <549386@nixpkgs.nixlore.dev>
References: <549386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549386/commits/5506449838d522a39a08636e287778e30d0f0de1
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/aa/aaphoto/package.nix                  |  2 +-
 pkgs/by-name/ac/ac-library/package.nix               |  2 +-
 pkgs/by-name/ad/adios2/package.nix                   |  2 +-
 .../by-name/an/android-translation-layer/package.nix |  2 +-
 pkgs/by-name/an/anyk/package.nix                     |  2 +-
 pkgs/by-name/ap/apvlv/package.nix                    |  2 +-
 pkgs/by-name/ar/art-standalone/package.nix           |  2 +-
 pkgs/by-name/as/asdbctl/package.nix                  |  2 +-
 pkgs/by-name/ba/bazel_8/package.nix                  |  2 +-
 pkgs/by-name/ba/bazel_9/package.nix                  |  2 +-
 pkgs/by-name/be/berry/package.nix                    |  2 +-
 .../bi/bibata-cursors-translucent/package.nix        |  2 +-
 pkgs/by-name/bi/bigpemu/update.sh                    |  4 ++--
 pkgs/by-name/bl/blink-qt/package.nix                 |  2 +-
 pkgs/by-name/bl/blobtools/package.nix                |  2 +-
 pkgs/by-name/bl/blockhash/package.nix                |  2 +-
 pkgs/by-name/bl/bluetuith/package.nix                |  6 +++---
 pkgs/by-name/bl/bluez-alsa/package.nix               |  4 ++--
 pkgs/by-name/bt/bttf/package.nix                     |  2 +-
 pkgs/by-name/bu/buttermanager/package.nix            |  2 +-
 pkgs/by-name/c-/c-intro-and-ref/package.nix          |  2 +-
 pkgs/by-name/ca/camera-streamer/package.nix          |  2 +-
 pkgs/by-name/ca/cargo-codspeed/package.nix           |  2 +-
 pkgs/by-name/ca/catalyst/package.nix                 |  2 +-
 pkgs/by-name/ca/catnest/package.nix                  |  2 +-
 pkgs/by-name/ch/chez-matchable/package.nix           |  2 +-
 pkgs/by-name/ci/circleci-cli/package.nix             |  2 +-
 pkgs/by-name/cj/cjdns-tools/package.nix              |  2 +-
 pkgs/by-name/cm/cmctl/package.nix                    |  2 +-
 pkgs/by-name/co/codebuff/update.sh                   |  2 +-
 pkgs/by-name/cr/cramfsswap/package.nix               |  2 +-
 pkgs/by-name/cs/csa/package.nix                      |  2 +-
 pkgs/by-name/da/daemonize/package.nix                |  2 +-
 pkgs/by-name/da/datovka/package.nix                  |  2 +-
 pkgs/by-name/db/dbeaver-bin/update.sh                |  2 +-
 pkgs/by-name/de/deark/package.nix                    |  2 +-
 pkgs/by-name/de/deepfilternet/package.nix            |  2 +-
 pkgs/by-name/de/devpi-server/unwrapped.nix           |  2 +-
 pkgs/by-name/dn/dnslink-std-go/package.nix           |  2 +-
 pkgs/by-name/dq/dq/package.nix                       |  2 +-
 pkgs/by-name/dr/dragmap/package.nix                  |  2 +-
 pkgs/by-name/du/duplicati/update.sh                  | 12 ++++++------
 pkgs/by-name/ea/eask-cli/package.nix                 |  2 +-
 pkgs/by-name/ed/edgetx/package.nix                   |  2 +-
 pkgs/by-name/en/ente-auth/package.nix                |  2 +-
 pkgs/by-name/en/ente-web/package.nix                 |  2 +-
 pkgs/by-name/er/er-patcher/package.nix               |  2 +-
 pkgs/by-name/er/erigon/package.nix                   |  2 +-
 pkgs/by-name/eu/eukleides/package.nix                |  2 +-
 pkgs/by-name/fa/farstream/package.nix                |  2 +-
 pkgs/by-name/fa/fast-cli-zig/package.nix             |  2 +-
 pkgs/by-name/fi/fil-plugins/package.nix              |  2 +-
 pkgs/by-name/fi/firefox_decrypt/package.nix          |  2 +-
 pkgs/by-name/fl/flexibee/package.nix                 |  2 +-
 pkgs/by-name/fo/footswitch/package.nix               |  2 +-
 pkgs/by-name/fr/frescobaldi/package.nix              |  2 +-
 pkgs/by-name/fr/frigate/package.nix                  |  2 +-
 pkgs/by-name/ga/gam/package.nix                      |  2 +-
 pkgs/by-name/ga/gaw/package.nix                      |  2 +-
 pkgs/by-name/gf/gfan/package.nix                     |  2 +-
 pkgs/by-name/gi/gildas/update.py                     |  2 +-
 pkgs/by-name/gi/git-point/package.nix                |  2 +-
 pkgs/by-name/gi/gitlab/package.nix                   |  2 +-
 pkgs/by-name/gl/glusterfs/package.nix                |  2 +-
 pkgs/by-name/gn/gnome-network-displays/package.nix   |  2 +-
 pkgs/by-name/go/go-motion/package.nix                |  2 +-
 pkgs/by-name/go/golex/package.nix                    |  2 +-
 pkgs/by-name/go/gomuks-web/update.sh                 |  2 +-
 pkgs/by-name/gp/gpredict/package.nix                 |  2 +-
 pkgs/by-name/gp/gprolog/package.nix                  |  2 +-
 pkgs/by-name/gp/gpx-animator/package.nix             |  2 +-
 pkgs/by-name/gr/grisbi/package.nix                   |  2 +-
 pkgs/by-name/gt/gtklock/package.nix                  |  2 +-
 pkgs/by-name/he/hekatomb/package.nix                 |  2 +-
 pkgs/by-name/hy/hyperscrypt-font/package.nix         |  2 +-
 pkgs/by-name/ic/icecast/package.nix                  |  2 +-
 pkgs/by-name/ic/iconic/package.nix                   |  2 +-
 pkgs/by-name/id/idevicerestore/package.nix           |  2 +-
 pkgs/by-name/if/ifstat-legacy/package.nix            |  2 +-
 pkgs/by-name/in/intel-media-sdk/package.nix          |  2 +-
 pkgs/by-name/ip/iproute2mac/package.nix              |  2 +-
 pkgs/by-name/ip/ipv6calc/package.nix                 |  6 +++---
 pkgs/by-name/ir/iro/package.nix                      |  2 +-
 pkgs/by-name/ir/irpf/package.nix                     |  4 ++--
 pkgs/by-name/it/itools/package.nix                   |  2 +-
 pkgs/by-name/iw/iw4x-launcher/package.nix            |  2 +-
 pkgs/by-name/je/jellycli/package.nix                 |  2 +-
 pkgs/by-name/jf/jffi/package.nix                     |  2 +-
 pkgs/by-name/jq/jq/package.nix                       |  2 +-
 pkgs/by-name/ka/kahip/package.nix                    |  2 +-
 pkgs/by-name/ka/kapacitor/package.nix                |  2 +-
 pkgs/by-name/ka/kardolus-chatgpt-cli/package.nix     |  2 +-
 pkgs/by-name/kc/kcov/package.nix                     |  2 +-
 pkgs/by-name/ke/keama/package.nix                    |  2 +-
 pkgs/by-name/kh/khronos/package.nix                  |  2 +-
 pkgs/by-name/ki/kicad/update.sh                      |  2 +-
 pkgs/by-name/ki/kirc/package.nix                     |  2 +-
 pkgs/by-name/la/ladybird/package.nix                 |  2 +-
 pkgs/by-name/la/lasuite-docs/package.nix             |  2 +-
 pkgs/by-name/la/lasuite-drive/package.nix            |  2 +-
 pkgs/by-name/la/lasuite-meet/package.nix             |  2 +-
 pkgs/by-name/li/libdatovka/package.nix               |  2 +-
 pkgs/by-name/li/libe57format/package.nix             |  2 +-
 pkgs/by-name/li/libisds/package.nix                  |  2 +-
 pkgs/by-name/li/libnice/package.nix                  |  2 +-
 pkgs/by-name/li/libtelnet/package.nix                |  2 +-
 pkgs/by-name/li/libwtk-sdl2/package.nix              |  2 +-
 pkgs/by-name/li/libxcb-util/package.nix              |  2 +-
 pkgs/by-name/li/litemdview/package.nix               |  4 ++--
 pkgs/by-name/ll/lldpd/package.nix                    |  2 +-
 pkgs/by-name/lo/local-ai/package.nix                 |  6 +++---
 pkgs/by-name/lu/lubelogger/package.nix               |  2 +-
 pkgs/by-name/ma/macdylibbundler/package.nix          |  2 +-
 pkgs/by-name/ma/man-pages/package.nix                |  4 ++--
 pkgs/by-name/ma/maskprocessor/package.nix            |  2 +-
 pkgs/by-name/ma/matter-compiler/package.nix          |  4 ++--
 pkgs/by-name/mf/mfaktc/package.nix                   |  2 +-
 pkgs/by-name/mi/miktex/package.nix                   |  4 ++--
 pkgs/by-name/mi/minecraft-server/update.py           |  4 ++--
 pkgs/by-name/mi/miriway/package.nix                  |  2 +-
 pkgs/by-name/mo/mobsql/package.nix                   |  2 +-
 pkgs/by-name/ms/msedit/package.nix                   |  2 +-
 pkgs/by-name/mv/mvapich/package.nix                  |  2 +-
 .../netbox_4_5/plugins/netbox-documents/package.nix  |  2 +-
 .../plugins/netbox-plugin-prometheus-sd/package.nix  |  2 +-
 pkgs/by-name/ni/nitrokey-app2/package.nix            |  2 +-
 pkgs/by-name/ni/nix-weather/package.nix              |  2 +-
 pkgs/by-name/nl/nload/package.nix                    |  2 +-
 pkgs/by-name/no/noctalia-qs/package.nix              |  2 +-
 pkgs/by-name/no/noisetorch/package.nix               |  2 +-
 pkgs/by-name/no/nomad-autoscaler/package.nix         |  2 +-
 pkgs/by-name/no/notion-app-enhanced/package.nix      |  2 +-
 pkgs/by-name/oa/oauth2-proxy/package.nix             |  2 +-
 pkgs/by-name/oc/octofetch/package.nix                |  2 +-
 pkgs/by-name/oc/octoprint/plugins.nix                |  2 +-
 pkgs/by-name/oc/octosuite/package.nix                |  2 +-
 pkgs/by-name/on/onnx/package.nix                     |  2 +-
 pkgs/by-name/op/openra/updater.sh                    |  2 +-
 pkgs/by-name/os/osmo-hlr/package.nix                 |  2 +-
 pkgs/by-name/os/osmo-msc/package.nix                 |  2 +-
 pkgs/by-name/ot/otel-desktop-viewer/package.nix      |  2 +-
 pkgs/by-name/pa/pandoc/package.nix                   |  2 +-
 pkgs/by-name/pd/pdfding/package.nix                  |  2 +-
 pkgs/by-name/pe/perfect_dark/package.nix             |  2 +-
 pkgs/by-name/ph/phd2/package.nix                     |  2 +-
 pkgs/by-name/ph/photofield/package.nix               |  2 +-
 pkgs/by-name/pi/picard/package.nix                   |  2 +-
 pkgs/by-name/pi/pies/package.nix                     |  4 ++--
 pkgs/by-name/pl/plex-desktop/update.sh               |  4 ++--
 pkgs/by-name/pl/plex-htpc/update.sh                  |  4 ++--
 pkgs/by-name/pl/plexamp/update-plexamp.sh            |  2 +-
 pkgs/by-name/pl/plikd/package.nix                    |  2 +-
 pkgs/by-name/pm/pmacct/package.nix                   |  2 +-
 pkgs/by-name/po/ponysay/package.nix                  |  2 +-
 pkgs/by-name/po/portablemc/package.nix               |  2 +-
 pkgs/by-name/po/pouf/package.nix                     |  2 +-
 pkgs/by-name/pr/prism-model-checker/package.nix      |  2 +-
 .../pr/prometheus-chrony-exporter/package.nix        |  2 +-
 .../pr/prometheus-tibber-exporter/package.nix        |  2 +-
 pkgs/by-name/pr/proton-ge-bin/package.nix            |  2 +-
 pkgs/by-name/pr/prr/package.nix                      |  2 +-
 pkgs/by-name/pr/prst/package.nix                     |  2 +-
 pkgs/by-name/pr/prusa-slicer/package.nix             |  2 +-
 pkgs/by-name/pu/pulumi-bin/update.sh                 |  2 +-
 pkgs/by-name/qg/qgo/package.nix                      |  2 +-
 pkgs/by-name/qi/qidi-studio/package.nix              |  2 +-
 pkgs/by-name/ql/qlementine-icons/package.nix         |  2 +-
 pkgs/by-name/qu/quick-lint-js/package.nix            |  2 +-
 pkgs/by-name/qu/quickjs/package.nix                  |  8 ++++----
 pkgs/by-name/qu/quickshell/package.nix               |  2 +-
 pkgs/by-name/ra/rawtherapee/package.nix              |  2 +-
 pkgs/by-name/rc/rcshist/package.nix                  |  2 +-
 pkgs/by-name/re/readability-extractor/package.nix    |  2 +-
 pkgs/by-name/re/reredirect/package.nix               |  2 +-
 pkgs/by-name/re/resnap/package.nix                   |  2 +-
 pkgs/by-name/ri/riemann-dash/package.nix             |  2 +-
 pkgs/by-name/rn/rnxcmp/test.nix                      |  4 ++--
 pkgs/by-name/ro/roslyn-ls/package.nix                |  2 +-
 pkgs/by-name/ru/rubiks/package.nix                   |  2 +-
 pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix  |  2 +-
 pkgs/by-name/s3/s3rs/package.nix                     |  2 +-
 pkgs/by-name/sc/sc/package.nix                       |  2 +-
 pkgs/by-name/sd/SDL2_gfx/package.nix                 |  2 +-
 pkgs/by-name/sd/SDL_gfx/package.nix                  |  2 +-
 pkgs/by-name/se/seashells/package.nix                |  2 +-
 pkgs/by-name/se/servarr-ffmpeg/package.nix           |  2 +-
 pkgs/by-name/si/sieve-connect/package.nix            |  2 +-
 pkgs/by-name/si/silverfort-client/package.nix        |  2 +-
 pkgs/by-name/sn/snabb/package.nix                    |  2 +-
 pkgs/by-name/sn/snowcat/package.nix                  |  2 +-
 pkgs/by-name/so/solarus-launcher/package.nix         |  2 +-
 pkgs/by-name/so/solarus-quest-editor/package.nix     |  2 +-
 pkgs/by-name/so/solarus/package.nix                  |  2 +-
 pkgs/by-name/sp/speed-cloudflare-cli/package.nix     |  2 +-
 pkgs/by-name/sp/spideroak/package.nix                |  2 +-
 pkgs/by-name/sp/spotify/update.sh                    |  2 +-
 pkgs/by-name/sq/sqlcipher/package.nix                |  2 +-
 pkgs/by-name/sr/srt-live-server/package.nix          |  2 +-
 pkgs/by-name/st/stardust-xr-gravity/package.nix      |  2 +-
 pkgs/by-name/st/static-server/package.nix            |  2 +-
 pkgs/by-name/st/stegsolve/package.nix                |  2 +-
 pkgs/by-name/su/subjs/package.nix                    |  6 +++---
 pkgs/by-name/sw/swaylock-plugin/package.nix          |  2 +-
 pkgs/by-name/sw/swingsane/package.nix                |  2 +-
 pkgs/by-name/sy/sysfsutils/package.nix               |  2 +-
 .../te/technitium-dns-server-library/package.nix     |  2 +-
 pkgs/by-name/te/technitium-dns-server/package.nix    |  2 +-
 pkgs/by-name/te/teensy-udev-rules/package.nix        |  2 +-
 pkgs/by-name/te/telegraf/package.nix                 |  2 +-
 pkgs/by-name/te/terminal-parrot/package.nix          |  2 +-
 pkgs/by-name/ti/tidal/update.sh                      |  2 +-
 pkgs/by-name/ti/tinyemu/package.nix                  |  6 +++---
 pkgs/by-name/to/todoist-electron/package.nix         |  2 +-
 pkgs/by-name/tr/tr-patcher/package.nix               |  2 +-
 pkgs/by-name/tr/trayer/package.nix                   |  2 +-
 pkgs/by-name/ud/udiskie/package.nix                  |  2 +-
 pkgs/by-name/ud/udunits/package.nix                  |  2 +-
 pkgs/by-name/ug/ugarit/package.nix                   |  2 +-
 pkgs/by-name/ul/ultrastardx/package.nix              |  2 +-
 pkgs/by-name/vc/vcv-rack/package.nix                 |  2 +-
 pkgs/by-name/ve/vector/package.nix                   |  2 +-
 pkgs/by-name/vi/viewnior/package.nix                 |  2 +-
 pkgs/by-name/vy/vym/package.nix                      |  2 +-
 pkgs/by-name/wa/wabt/package.nix                     |  2 +-
 pkgs/by-name/wa/warp-terminal/update.sh              |  4 ++--
 pkgs/by-name/wa/wasm-component-ld/package.nix        |  2 +-
 pkgs/by-name/we/weblate/package.nix                  |  4 ++--
 pkgs/by-name/wi/widevine-cdm/aarch64-linux.nix       |  2 +-
 pkgs/by-name/wo/wordlists/package.nix                |  2 +-
 pkgs/by-name/wp/wpgtk/package.nix                    |  2 +-
 pkgs/by-name/wr/wraith/package.nix                   |  2 +-
 pkgs/by-name/xe/xen/package.nix                      |  2 +-
 pkgs/by-name/xf/xfsdump/package.nix                  |  2 +-
 pkgs/by-name/xk/xkbutils/package.nix                 |  2 +-
 pkgs/by-name/xs/xsane/package.nix                    |  2 +-
 pkgs/by-name/xs/xscast/package.nix                   |  2 +-
 pkgs/by-name/xv/xvkbd/package.nix                    |  2 +-
 pkgs/by-name/ye/yelp-tools/package.nix               |  2 +-
 pkgs/by-name/yp/ypbind-mt/package.nix                |  2 +-
 pkgs/by-name/ze/zenmap/package.nix                   |  2 +-
 240 files changed, 272 insertions(+), 272 deletions(-)

diff --git a/pkgs/by-name/aa/aaphoto/package.nix b/pkgs/by-name/aa/aaphoto/package.nix
index 45f3393abeff..d3b8d672716d 100644
--- a/pkgs/by-name/aa/aaphoto/package.nix
+++ b/pkgs/by-name/aa/aaphoto/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
       saturation and gamma levels of the image by analization.
 
       This can be a solution for those kind of users who are not able to manage
-      and correct images with complicated graphical softwares, or just simply
+      and correct images with complicated graphical software, or just simply
       don't intend to spend a lot of time with manually correcting the images
       one-by-one.
     '';
diff --git a/pkgs/by-name/ac/ac-library/package.nix b/pkgs/by-name/ac/ac-library/package.nix
index bdbb3e5d2355..89d2f69875ea 100644
--- a/pkgs/by-name/ac/ac-library/package.nix
+++ b/pkgs/by-name/ac/ac-library/package.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstallCheck
   '';
 
-  # We don't need -fno-strict-overflow because it will break UBSanitize's overflow check especially when the operation number is static definded.
+  # We don't need -fno-strict-overflow because it will break UBSanitize's overflow check especially when the operation number is static defined.
   hardeningDisable = [ "strictoverflow" ];
 
   env = {
diff --git a/pkgs/by-name/ad/adios2/package.nix b/pkgs/by-name/ad/adios2/package.nix
index 65afc33e2528..8ede82c56e5f 100644
--- a/pkgs/by-name/ad/adios2/package.nix
+++ b/pkgs/by-name/ad/adios2/package.nix
@@ -126,7 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs =
     lib.optional mpiSupport mpi
-    # create meta package providing dist-info for python3Pacakges.adios2
+    # create meta package providing dist-info for python3Packages.adios2
     ++ lib.optional pythonSupport (
       python3Packages.mkPythonMetaPackage {
         inherit (finalAttrs) pname version meta;
diff --git a/pkgs/by-name/an/android-translation-layer/package.nix b/pkgs/by-name/an/android-translation-layer/package.nix
index 3f35e2d9e911..ba04ebf7601d 100644
--- a/pkgs/by-name/an/android-translation-layer/package.nix
+++ b/pkgs/by-name/an/android-translation-layer/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation {
     # Required gio-unix dependency is missing in meson.build
     ./add-gio-unix-dep.patch
 
-    # Patch custon Dex install dir
+    # Patch custom Dex install dir
     ./configure-dex-install-dir.patch
   ];
 
diff --git a/pkgs/by-name/an/anyk/package.nix b/pkgs/by-name/an/anyk/package.nix
index b9b453d61c03..4aa75828ad78 100644
--- a/pkgs/by-name/an/anyk/package.nix
+++ b/pkgs/by-name/an/anyk/package.nix
@@ -29,7 +29,7 @@ let
   # We don't really want to use openjdk8 because it's unusable on HiDPI
   # and people are more likely to have a modern OpenJDK installed.
   # We use Maven to resolve these unbundled dependencies.
-  # jdk_headless is just overriden so we don't have to fetch another OpenJDK for no reason.
+  # jdk_headless is just overridden so we don't have to fetch another OpenJDK for no reason.
   soapDeps = (maven.override { jdk_headless = jre; }).buildMavenPackage {
     pname = "anyk-soap-deps";
     version = "1.0.0";
diff --git a/pkgs/by-name/ap/apvlv/package.nix b/pkgs/by-name/ap/apvlv/package.nix
index f2d15f2fd2b0..706176c19d82 100644
--- a/pkgs/by-name/ap/apvlv/package.nix
+++ b/pkgs/by-name/ap/apvlv/package.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
   env = {
     # UTF-8 locale for translation generation
     LANG = "C.UTF8";
-    # accomodate #include <qt6/poppler-qt6.h>…
+    # accommodate #include <qt6/poppler-qt6.h>…
     NIX_CFLAGS_COMPILE = "-I${qt6Packages.poppler.dev}/include/poppler";
   };
 
diff --git a/pkgs/by-name/ar/art-standalone/package.nix b/pkgs/by-name/ar/art-standalone/package.nix
index cb7c5904a462..b7cdbc22912a 100644
--- a/pkgs/by-name/ar/art-standalone/package.nix
+++ b/pkgs/by-name/ar/art-standalone/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    # Do not hardocde addr2line binary path
+    # Do not hardcode addr2line binary path
     ./no-hardcode-path-addr2line.patch
     ./remove-wolfssljni.patch
   ];
diff --git a/pkgs/by-name/as/asdbctl/package.nix b/pkgs/by-name/as/asdbctl/package.nix
index 60b4087cbe77..65f9993e73d3 100644
--- a/pkgs/by-name/as/asdbctl/package.nix
+++ b/pkgs/by-name/as/asdbctl/package.nix
@@ -39,7 +39,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
 
   meta = {
-    description = "Apple Studio Display brightness controll";
+    description = "Apple Studio Display brightness control";
     mainProgram = "asdbctl";
     homepage = "https://github.com/juliuszint/asdbctl";
     changelog = "https://github.com/juliuszint/asdbctl/releases/tag/${finalAttrs.version}";
diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
index eb4388d842a1..5c0609ec4cf1 100644
--- a/pkgs/by-name/ba/bazel_8/package.nix
+++ b/pkgs/by-name/ba/bazel_8/package.nix
@@ -129,7 +129,7 @@ stdenv.mkDerivation rec {
     # guarantee that it will always run in any nix context.
     #
     # See also ./bazel_darwin_sandbox.patch in bazel_5. That patch uses
-    # NIX_BUILD_TOP env var to conditionnally disable sleep features inside the
+    # NIX_BUILD_TOP env var to conditionally disable sleep features inside the
     # sandbox.
     #
     # If you want to investigate the sandbox profile path,
diff --git a/pkgs/by-name/ba/bazel_9/package.nix b/pkgs/by-name/ba/bazel_9/package.nix
index 4b7d2b692d7a..4513ec119b2a 100644
--- a/pkgs/by-name/ba/bazel_9/package.nix
+++ b/pkgs/by-name/ba/bazel_9/package.nix
@@ -124,7 +124,7 @@ stdenv.mkDerivation rec {
     # guarantee that it will always run in any nix context.
     #
     # See also ./bazel_darwin_sandbox.patch in bazel_5. That patch uses
-    # NIX_BUILD_TOP env var to conditionnally disable sleep features inside the
+    # NIX_BUILD_TOP env var to conditionally disable sleep features inside the
     # sandbox.
     #
     # If you want to investigate the sandbox profile path,
diff --git a/pkgs/by-name/be/berry/package.nix b/pkgs/by-name/be/berry/package.nix
index 84eb367acb55..6a81420bdfc4 100644
--- a/pkgs/by-name/be/berry/package.nix
+++ b/pkgs/by-name/be/berry/package.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
         windows via a hotkey daemon such as sxhkd or expand functionality via
         shell scripts.
       - Small, hackable source code.
-      - Extensible themeing options with double borders, title bars, and window
+      - Extensible theming options with double borders, title bars, and window
         text.
       - Intuitively place new windows in unoccupied spaces.
       - Virtual desktops.
diff --git a/pkgs/by-name/bi/bibata-cursors-translucent/package.nix b/pkgs/by-name/bi/bibata-cursors-translucent/package.nix
index ed1f4b8457a3..63acc19437a1 100644
--- a/pkgs/by-name/bi/bibata-cursors-translucent/package.nix
+++ b/pkgs/by-name/bi/bibata-cursors-translucent/package.nix
@@ -25,7 +25,7 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   meta = {
-    description = "Translucent Varient of the Material Based Cursor";
+    description = "Translucent Variant of the Material Based Cursor";
     homepage = "https://github.com/silica-dev/Bibata_Cursor_Translucent";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/bi/bigpemu/update.sh b/pkgs/by-name/bi/bigpemu/update.sh
index 35bc2506561e..2b21fff67c9b 100755
--- a/pkgs/by-name/bi/bigpemu/update.sh
+++ b/pkgs/by-name/bi/bigpemu/update.sh
@@ -3,7 +3,7 @@
 set -eu -o pipefail
 page="https://www.richwhitehouse.com/jaguar/index.php?content=download"
 extractor='font:contains("Current Version") strong text{}'
-lastest_version="$(curl "$page" | pup "$extractor")"
+latest_version="$(curl "$page" | pup "$extractor")"
 update-source-version \
     --ignore-same-version \
-    bigpemu.unwrapped "$lastest_version"
+    bigpemu.unwrapped "$latest_version"
diff --git a/pkgs/by-name/bl/blink-qt/package.nix b/pkgs/by-name/bl/blink-qt/package.nix
index a4db2740ede7..fdf7bfce63df 100644
--- a/pkgs/by-name/bl/blink-qt/package.nix
+++ b/pkgs/by-name/bl/blink-qt/package.nix
@@ -21,7 +21,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   };
 
   patches = [
-    # Remove once https://github.com/AGProjects/blink-qt/pull/7 is mereged and tagged
+    # Remove once https://github.com/AGProjects/blink-qt/pull/7 is merged and tagged
     ./fix-none-account.patch
   ];
 
diff --git a/pkgs/by-name/bl/blobtools/package.nix b/pkgs/by-name/bl/blobtools/package.nix
index a7bf7717d918..3dcce0330808 100644
--- a/pkgs/by-name/bl/blobtools/package.nix
+++ b/pkgs/by-name/bl/blobtools/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
 
   meta = {
     homepage = "https://github.com/AndroidRoot/BlobTools";
-    description = "Tools for modifiying ASUS Transformer firmware";
+    description = "Tools for modifying ASUS Transformer firmware";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ ungeskriptet ];
     mainProgram = "blobpack";
diff --git a/pkgs/by-name/bl/blockhash/package.nix b/pkgs/by-name/bl/blockhash/package.nix
index ff236bf394bb..b986b6bb7a15 100644
--- a/pkgs/by-name/bl/blockhash/package.nix
+++ b/pkgs/by-name/bl/blockhash/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/commonsmachinery/blockhash";
     description = ''
       This is a perceptual image hash calculation tool based on algorithm
-      descibed in Block Mean Value Based Image Perceptual Hashing by Bian Yang,
+      described in Block Mean Value Based Image Perceptual Hashing by Bian Yang,
       Fan Gu and Xiamu Niu.
     '';
     license = lib.licenses.mit;
diff --git a/pkgs/by-name/bl/bluetuith/package.nix b/pkgs/by-name/bl/bluetuith/package.nix
index f2584cfdeb8f..d66020b995e2 100644
--- a/pkgs/by-name/bl/bluetuith/package.nix
+++ b/pkgs/by-name/bl/bluetuith/package.nix
@@ -30,11 +30,11 @@ buildGoModule (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "TUI-based bluetooth connection manager";
+    description = "TUI-based Bluetooth connection manager";
     longDescription = ''
       Bluetuith can transfer files via OBEX, perform authenticated pairing,
-      and (dis)connect different bluetooth devices. It interacts with bluetooth
-      adapters and can toogle their power and discovery state. Bluetuith can also
+      and (dis)connect different Bluetooth devices. It interacts with Bluetooth
+      adapters and can toggle their power and discovery state. Bluetuith can also
       manage Bluetooth-based networking/tethering (PANU/DUN) and remote control
       devices. The TUI has mouse support.
     '';
diff --git a/pkgs/by-name/bl/bluez-alsa/package.nix b/pkgs/by-name/bl/bluez-alsa/package.nix
index 41fe72114c04..f396a7720525 100644
--- a/pkgs/by-name/bl/bluez-alsa/package.nix
+++ b/pkgs/by-name/bl/bluez-alsa/package.nix
@@ -78,9 +78,9 @@ stdenv.mkDerivation (finalAttrs: {
       playback and capture.
 
       Some backstory: Bluez 5 removed built-in support for ALSA in favor of a
-      generic interface for 3rd party appliations. Thereafter, PulseAudio
+      generic interface for 3rd party applications. Thereafter, PulseAudio
       implemented a backend for that interface and became the only way to get
-      Bluetooth audio with Bluez 5. Users prefering ALSA stayed on Bluez 4.
+      Bluetooth audio with Bluez 5. Users preferring ALSA stayed on Bluez 4.
       However, Bluez 4 eventually became deprecated.
 
       This package is a rebirth of a direct interface between ALSA and Bluez 5,
diff --git a/pkgs/by-name/bt/bttf/package.nix b/pkgs/by-name/bt/bttf/package.nix
index 94eb71eb8ec7..e5c86fe0248c 100644
--- a/pkgs/by-name/bt/bttf/package.nix
+++ b/pkgs/by-name/bt/bttf/package.nix
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
 
   meta = {
-    description = "Command line tool for datetime arithmetic, parsing, formatting and more. Replacment for biff";
+    description = "Command line tool for datetime arithmetic, parsing, formatting and more. Replacement for biff";
     homepage = "https://github.com/BurntSushi/bttf";
     changelog = "https://github.com/BurntSushi/bttf/releases/tag/${finalAttrs.src.tag}";
     license = with lib.licenses; [
diff --git a/pkgs/by-name/bu/buttermanager/package.nix b/pkgs/by-name/bu/buttermanager/package.nix
index 8a77c96a2614..fef9f87e23b7 100644
--- a/pkgs/by-name/bu/buttermanager/package.nix
+++ b/pkgs/by-name/bu/buttermanager/package.nix
@@ -46,7 +46,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   '';
 
   meta = {
-    description = "Btrfs tool for managing snapshots, balancing filesystems and upgrading the system safetly";
+    description = "Btrfs tool for managing snapshots, balancing filesystems and upgrading the system safely";
     homepage = "https://github.com/egara/buttermanager";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ t4ccer ];
diff --git a/pkgs/by-name/c-/c-intro-and-ref/package.nix b/pkgs/by-name/c-/c-intro-and-ref/package.nix
index a0ecd2f9fb8a..2831155085bb 100644
--- a/pkgs/by-name/c-/c-intro-and-ref/package.nix
+++ b/pkgs/by-name/c-/c-intro-and-ref/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     texliveBasic
   ];
 
-  # Remove pre-built documentaton artifacts
+  # Remove pre-built documentation artifacts
   postConfigure = ''
     make clean
   '';
diff --git a/pkgs/by-name/ca/camera-streamer/package.nix b/pkgs/by-name/ca/camera-streamer/package.nix
index 25503cf16bcb..875bbaeb22f2 100644
--- a/pkgs/by-name/ca/camera-streamer/package.nix
+++ b/pkgs/by-name/ca/camera-streamer/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
   };
 
   # not sure why the -Werror isn't being an issue for the project maintainer
-  # my best guess is it's because the project README specifices
+  # my best guess is it's because the project README specifies
   # "Debian Bookworm" as a requirement which provides gcc12 by default
   postPatch = ''
     sed -i 's|git submodule update.*||' Makefile
diff --git a/pkgs/by-name/ca/cargo-codspeed/package.nix b/pkgs/by-name/ca/cargo-codspeed/package.nix
index 3d276079ccb8..d5e4f8277ee5 100644
--- a/pkgs/by-name/ca/cargo-codspeed/package.nix
+++ b/pkgs/by-name/ca/cargo-codspeed/package.nix
@@ -40,7 +40,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # requires an extra dependency, blit
     "--skip=test_package_in_deps_build"
 
-    # requires criteron, which requires additional dependencies
+    # requires criterion, which requires additional dependencies
     "--skip=test_cargo_config_rustflags"
 
     # requires additional dependencies
diff --git a/pkgs/by-name/ca/catalyst/package.nix b/pkgs/by-name/ca/catalyst/package.nix
index 59fd8080d95b..f9a1a7e58402 100644
--- a/pkgs/by-name/ca/catalyst/package.nix
+++ b/pkgs/by-name/ca/catalyst/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   propagatedBuildInputs =
-    # create meta package providing dist-info for python3Pacakges.catalyst that common cmake build does not do
+    # create meta package providing dist-info for python3Packages.catalyst that common cmake build does not do
     lib.optional pythonSupport (
       python3Packages.mkPythonMetaPackage {
         inherit (finalAttrs) pname version meta;
diff --git a/pkgs/by-name/ca/catnest/package.nix b/pkgs/by-name/ca/catnest/package.nix
index 3e2349818818..8c78f1786416 100644
--- a/pkgs/by-name/ca/catnest/package.nix
+++ b/pkgs/by-name/ca/catnest/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Small, single-file and POSIX-compatible substituion for systemd-sysusers";
+    description = "Small, single-file and POSIX-compatible substitution for systemd-sysusers";
     homepage = "https://github.com/eweOS/catnest";
     license = lib.licenses.mit;
     mainProgram = "catnest";
diff --git a/pkgs/by-name/ch/chez-matchable/package.nix b/pkgs/by-name/ch/chez-matchable/package.nix
index 5242c7bdef90..229bf43e9ddb 100644
--- a/pkgs/by-name/ch/chez-matchable/package.nix
+++ b/pkgs/by-name/ch/chez-matchable/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = false;
 
   meta = {
-    description = "Library for ChezScheme providing the portable hygenic pattern matcher by Alex Shinn";
+    description = "Library for ChezScheme providing the portable hygienic pattern matcher by Alex Shinn";
     homepage = "https://github.com/fedeinthemix/chez-matchable/";
     maintainers = [ lib.maintainers.jitwit ];
     license = lib.licenses.publicDomain;
diff --git a/pkgs/by-name/ci/circleci-cli/package.nix b/pkgs/by-name/ci/circleci-cli/package.nix
index 425dfa68f6ae..70b86c7b2965 100644
--- a/pkgs/by-name/ci/circleci-cli/package.nix
+++ b/pkgs/by-name/ci/circleci-cli/package.nix
@@ -42,7 +42,7 @@ buildGoModule (finalAttrs: {
     # Box blurb edited from the AUR package circleci-cli
     description = ''
       Command to enable you to reproduce the CircleCI environment locally and
-      run jobs as if they were running on the hosted CirleCI application.
+      run jobs as if they were running on the hosted CircleCI application.
     '';
     maintainers = [ ];
     mainProgram = "circleci";
diff --git a/pkgs/by-name/cj/cjdns-tools/package.nix b/pkgs/by-name/cj/cjdns-tools/package.nix
index 43c2fb28cafb..37c565083516 100644
--- a/pkgs/by-name/cj/cjdns-tools/package.nix
+++ b/pkgs/by-name/cj/cjdns-tools/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation {
 
   meta = {
     homepage = "https://github.com/cjdelisle/cjdns";
-    description = "Tools for cjdns managment";
+    description = "Tools for cjdns management";
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
diff --git a/pkgs/by-name/cm/cmctl/package.nix b/pkgs/by-name/cm/cmctl/package.nix
index 9af09c6a382b..484978076461 100644
--- a/pkgs/by-name/cm/cmctl/package.nix
+++ b/pkgs/by-name/cm/cmctl/package.nix
@@ -50,7 +50,7 @@ buildGoModule (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Command line utility to interact with a cert-manager instalation on Kubernetes";
+    description = "Command line utility to interact with a cert-manager installation on Kubernetes";
     mainProgram = "cmctl";
     longDescription = ''
       cert-manager adds certificates and certificate issuers as resource types
diff --git a/pkgs/by-name/co/codebuff/update.sh b/pkgs/by-name/co/codebuff/update.sh
index c37afd4acb79..31478b9668f6 100755
--- a/pkgs/by-name/co/codebuff/update.sh
+++ b/pkgs/by-name/co/codebuff/update.sh
@@ -10,6 +10,6 @@ cd "$(dirname "${BASH_SOURCE[0]}")"
 npm i --package-lock-only codebuff@"$version"
 rm -f package.json
 
-# Update version and hases
+# Update version and hashes
 cd -
 nix-update codebuff --version "$version"
diff --git a/pkgs/by-name/cr/cramfsswap/package.nix b/pkgs/by-name/cr/cramfsswap/package.nix
index 080e4abb847d..f4a09ecc192b 100644
--- a/pkgs/by-name/cr/cramfsswap/package.nix
+++ b/pkgs/by-name/cr/cramfsswap/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Swap endianess of a cram filesystem (cramfs)";
+    description = "Swap endianness of a cram filesystem (cramfs)";
     mainProgram = "cramfsswap";
     homepage = "https://packages.debian.org/sid/utils/cramfsswap";
     license = lib.licenses.gpl2Only;
diff --git a/pkgs/by-name/cs/csa/package.nix b/pkgs/by-name/cs/csa/package.nix
index 348512cacfa4..c48c6c0c8f6b 100644
--- a/pkgs/by-name/cs/csa/package.nix
+++ b/pkgs/by-name/cs/csa/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     longDescription = ''
       CSA means : Contrôle Signal Audio.
       It contains the following plugins:
-      Emphazised Limiter, Cellular Leveler, Simple right/left amplifier. Blind Peak Meter.
+      Emphasised Limiter, Cellular Leveler, Simple right/left amplifier. Blind Peak Meter.
     '';
     license = lib.licenses.gpl3;
     maintainers = [ lib.maintainers.magnetophon ];
diff --git a/pkgs/by-name/da/daemonize/package.nix b/pkgs/by-name/da/daemonize/package.nix
index a08e31d6d3c7..8e7cca0bd418 100644
--- a/pkgs/by-name/da/daemonize/package.nix
+++ b/pkgs/by-name/da/daemonize/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    # conbination of:
+    # combination of:
     # https://github.com/bmc/daemonize/commit/eaf4746d47e171e7b8655690eb1e91fc216f2866
     # https://github.com/bmc/daemonize/pull/39
     ./include-write-prototype.patch
diff --git a/pkgs/by-name/da/datovka/package.nix b/pkgs/by-name/da/datovka/package.nix
index 1c64adf305ad..99429cfb8003 100644
--- a/pkgs/by-name/da/datovka/package.nix
+++ b/pkgs/by-name/da/datovka/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    description = "Client application for operating Czech government-provided Databox infomation system";
+    description = "Client application for operating Czech government-provided Databox information system";
     homepage = "https://www.datovka.cz/";
     license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.mmahut ];
diff --git a/pkgs/by-name/db/dbeaver-bin/update.sh b/pkgs/by-name/db/dbeaver-bin/update.sh
index 8a1e992dcef1..4729fd1c248a 100755
--- a/pkgs/by-name/db/dbeaver-bin/update.sh
+++ b/pkgs/by-name/db/dbeaver-bin/update.sh
@@ -20,7 +20,7 @@ for i in \
     "aarch64-linux linux-aarch64.tar.gz" \
     "aarch64-darwin macos-aarch64.dmg"
 do
-    # shellcheck disable=SC2086 # $i is intentionally splitted to $1 and $2
+    # shellcheck disable=SC2086 # $i is intentionally split to $1 and $2
     set -- $i
     prefetch=$(nix-prefetch-url "https://github.com/dbeaver/dbeaver/releases/download/$latestVersion/dbeaver-ce-$latestVersion-$2")
     hash=$(nix-hash --type sha256 --to-sri "$prefetch")
diff --git a/pkgs/by-name/de/deark/package.nix b/pkgs/by-name/de/deark/package.nix
index c70eb9a2d3b0..dd7a93ebb059 100644
--- a/pkgs/by-name/de/deark/package.nix
+++ b/pkgs/by-name/de/deark/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
       #                copyright messages are not removed, and no monies are exchanged"
       #                + waiver of liability)
       unfreeRedistributable
-      # lzhuf.* (no copywrite notice, predates standardized licenses,
+      # lzhuf.* (no copyright notice, predates standardized licenses,
       #          widely distributed & intent appears to be free use)
       # "By necessity, Deark contains knowledge about how to decode various
       # third-party file formats. This knowledge includes data structures,
diff --git a/pkgs/by-name/de/deepfilternet/package.nix b/pkgs/by-name/de/deepfilternet/package.nix
index 0d2a39c49f80..aba04c170ecf 100644
--- a/pkgs/by-name/de/deepfilternet/package.nix
+++ b/pkgs/by-name/de/deepfilternet/package.nix
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   meta = {
-    description = "Noise supression using deep filtering";
+    description = "Noise suppression using deep filtering";
     homepage = "https://github.com/Rikorose/DeepFilterNet";
     license = with lib.licenses; [
       mit
diff --git a/pkgs/by-name/de/devpi-server/unwrapped.nix b/pkgs/by-name/de/devpi-server/unwrapped.nix
index 4e49c2407af4..d5c74d2e3bb3 100644
--- a/pkgs/by-name/de/devpi-server/unwrapped.nix
+++ b/pkgs/by-name/de/devpi-server/unwrapped.nix
@@ -96,7 +96,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   # root_passwd_hash tries to write to store
-  # TestMirrorIndexThings tries to write to /var through ngnix
+  # TestMirrorIndexThings tries to write to /var through nginx
   # nginx tests try to write to /var
   preCheck = ''
     export PATH=$PATH:$out/bin
diff --git a/pkgs/by-name/dn/dnslink-std-go/package.nix b/pkgs/by-name/dn/dnslink-std-go/package.nix
index 07cc12777c12..a94aa8567519 100644
--- a/pkgs/by-name/dn/dnslink-std-go/package.nix
+++ b/pkgs/by-name/dn/dnslink-std-go/package.nix
@@ -14,7 +14,7 @@ buildGoModule (finalAttrs: {
     hash = "sha256-aATnNDUogNS4jBoWxUAFYFMa2ZS0+th3XH+1KWqwfWQ=";
   };
   vendorHash = "sha256-RH55yfIO9jHLbjtEdUF5QpL5ILV5ctX2hBYBJWutmUA=";
-  doCheck = false; # Uses network, unsuprisingly.
+  doCheck = false; # Uses network, unsurprisingly.
   meta = {
     changelog = "https://github.com/dnslink-std/go/releases/tag/v${finalAttrs.version}";
     description = "Reference implementation for DNSLink in golang";
diff --git a/pkgs/by-name/dq/dq/package.nix b/pkgs/by-name/dq/dq/package.nix
index ae9db4717ede..cc994b790809 100644
--- a/pkgs/by-name/dq/dq/package.nix
+++ b/pkgs/by-name/dq/dq/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Recursive DNS/DNSCurve server and comandline tool";
+    description = "Recursive DNS/DNSCurve server and commandline tool";
     homepage = "https://github.com/janmojzis/dq";
     changelog = "https://github.com/janmojzis/dq/releases/tag/${finalAttrs.version}";
     license = with lib.licenses; [
diff --git a/pkgs/by-name/dr/dragmap/package.nix b/pkgs/by-name/dr/dragmap/package.nix
index 1c2898efb370..8f554102db65 100644
--- a/pkgs/by-name/dr/dragmap/package.nix
+++ b/pkgs/by-name/dr/dragmap/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "dragen-os";
     longDescription = ''
       DRAGMAP is an open-source software implementation of the DRAGEN mapper,
-      which the Illumina team created to procude the same results as their
+      which the Illumina team created to produce the same results as their
       proprietary DRAGEN hardware.
     '';
     homepage = "https://github.com/Illumina/DRAGMAP";
diff --git a/pkgs/by-name/du/duplicati/update.sh b/pkgs/by-name/du/duplicati/update.sh
index 663b40c08634..8fb6dd0582cf 100755
--- a/pkgs/by-name/du/duplicati/update.sh
+++ b/pkgs/by-name/du/duplicati/update.sh
@@ -3,7 +3,7 @@
 
 set -euo pipefail
 
-OWNNER="duplicati"
+OWNER="duplicati"
 REPO="duplicati"
 
 SCRIPT_DIR=$(dirname "$(readlink -f "$0")")
@@ -12,7 +12,7 @@ TARGET="$SCRIPT_DIR/package.nix"
 TMP=$(mktemp -d)
 trap 'rm -rf "$TMP"' EXIT
 
-TAG=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s "https://api.github.com/repos/$OWNNER/$REPO/tags" |
+TAG=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s "https://api.github.com/repos/$OWNER/$REPO/tags" |
   jq -r '.[].name' |
   grep -E '^v[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+_stable_' |
   sort -Vr |
@@ -22,12 +22,12 @@ VERSION=$(echo "$TAG" | cut -d_ -f1 | sed 's/^v//')
 CHANNEL=$(echo "$TAG" | cut -d_ -f2)
 DATE=$(echo "$TAG" | cut -d_ -f3)
 
-HASH=$(nix-prefetch-github $OWNNER $REPO --rev "$TAG" |
+HASH=$(nix-prefetch-github $OWNER $REPO --rev "$TAG" |
   jq -r '.hash')
 
 curl -sL \
   -o "$TMP/package.json" \
-  "https://raw.githubusercontent.com/$OWNNER/$REPO/$TAG/Duplicati/Server/webroot/ngclient/package.json"
+  "https://raw.githubusercontent.com/$OWNER/$REPO/$TAG/Duplicati/Server/webroot/ngclient/package.json"
 
 NGCLIENT_VERSION=$(
   jq -r '.dependencies["@duplicati/ngclient"]' \
@@ -40,13 +40,13 @@ NGCLIENT_REV=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} \
   jq -r '.items[0].sha')
 
 NGCLIENT_HASH=$(
-  nix-prefetch-github $OWNNER ngclient --rev "$NGCLIENT_REV" |
+  nix-prefetch-github $OWNER ngclient --rev "$NGCLIENT_REV" |
     jq -r .hash
 )
 
 curl -sL \
   -o "$TMP/package-lock.json" \
-  "https://raw.githubusercontent.com/$OWNNER/ngclient/$NGCLIENT_REV/package-lock.json"
+  "https://raw.githubusercontent.com/$OWNER/ngclient/$NGCLIENT_REV/package-lock.json"
 
 NGCLIENT_NPM_DEPS_HASH="$(prefetch-npm-deps "$TMP"/package-lock.json)"
 
diff --git a/pkgs/by-name/ea/eask-cli/package.nix b/pkgs/by-name/ea/eask-cli/package.nix
index 0afd665f83f1..a051cbf1415c 100644
--- a/pkgs/by-name/ea/eask-cli/package.nix
+++ b/pkgs/by-name/ea/eask-cli/package.nix
@@ -33,7 +33,7 @@ buildNpmPackage (finalAttrs: {
 
   meta = {
     changelog = "https://github.com/emacs-eask/cli/blob/${finalAttrs.version}/CHANGELOG.md";
-    description = "CLI for building, runing, testing, and managing your Emacs Lisp dependencies";
+    description = "CLI for building, running, testing, and managing your Emacs Lisp dependencies";
     homepage = "https://emacs-eask.github.io/";
     license = lib.licenses.gpl3Plus;
     mainProgram = "eask";
diff --git a/pkgs/by-name/ed/edgetx/package.nix b/pkgs/by-name/ed/edgetx/package.nix
index 36b4d2af3ee2..7b915408afff 100644
--- a/pkgs/by-name/ed/edgetx/package.nix
+++ b/pkgs/by-name/ed/edgetx/package.nix
@@ -38,7 +38,7 @@ let
     ]
   );
 
-  # paches are needed to fix build with CMake 4
+  # patches are needed to fix build with CMake 4
   yaml-cppSrc = applyPatches {
     inherit (yaml-cpp) src;
     patches = yaml-cpp.patches or [ ];
diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
index 8e401dad5ba9..4bd23dfbe295 100644
--- a/pkgs/by-name/en/ente-auth/package.nix
+++ b/pkgs/by-name/en/ente-auth/package.nix
@@ -34,7 +34,7 @@ flutter.buildFlutterApplication rec {
 
   customSourceBuilders.ente_strings =
     { version, src, ... }:
-    # There currently is no covenient way to setup the flutter SDK outside of apps
+    # There currently is no convenient way to setup the flutter SDK outside of apps
     # and we can't move this to the app's own build phase as it would still reference
     # the immutable source variant without the generated l10n files.
     flutter.buildFlutterApplication {
diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
index 552f1df0d8f0..5e5edbf27407 100644
--- a/pkgs/by-name/en/ente-web/package.nix
+++ b/pkgs/by-name/en/ente-web/package.nix
@@ -12,7 +12,7 @@
   wasm-pack,
   writeScript,
   extraBuildEnv ? { },
-  # This package contains serveral sub-applications. This specifies which of them you want to build.
+  # This package contains several sub-applications. This specifies which of them you want to build.
   enteApp ? "photos",
   # Accessing some apps (such as account) directly will result in a hardcoded redirect to ente.io.
   # To prevent users from accidentally logging in to ente.io instead of the selfhosted instance, you
diff --git a/pkgs/by-name/er/er-patcher/package.nix b/pkgs/by-name/er/er-patcher/package.nix
index 6f17a814ca33..ef7431c32ea9 100644
--- a/pkgs/by-name/er/er-patcher/package.nix
+++ b/pkgs/by-name/er/er-patcher/package.nix
@@ -33,7 +33,7 @@ stdenvNoCC.mkDerivation rec {
     longDescription = ''
       A tool aimed at enhancing the experience when playing the game on linux through proton or natively on windows.
       This tool is based on patching the game executable through hex-edits. However it is done in a safe and non-destructive way,
-      that ensures the patched executable is never run with EAC enabled (unless explicity told to do so). Use at your own risk!
+      that ensures the patched executable is never run with EAC enabled (unless explicitly told to do so). Use at your own risk!
     '';
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.sigmasquadron ];
diff --git a/pkgs/by-name/er/erigon/package.nix b/pkgs/by-name/er/erigon/package.nix
index bd7a5df7c2fb..50b967731c0f 100644
--- a/pkgs/by-name/er/erigon/package.nix
+++ b/pkgs/by-name/er/erigon/package.nix
@@ -38,7 +38,7 @@ buildGoModule (finalAttrs: {
     # > Some binaries contain forbidden references to /build/.
     #
     # If we need it in the future, we should consider packaging silkworm and silkworm-go
-    # as depenedencies explicitly.
+    # as dependencies explicitly.
     "nosilkworm"
   ];
 
diff --git a/pkgs/by-name/eu/eukleides/package.nix b/pkgs/by-name/eu/eukleides/package.nix
index 91b9f6f4c7f5..a2a3271d824d 100644
--- a/pkgs/by-name/eu/eukleides/package.nix
+++ b/pkgs/by-name/eu/eukleides/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     ./use-CC.patch
     # allow PostScript transparency in epstopdf call
     ./gs-allowpstransparency.patch
-    # fix curly brace escaping in eukleides.texi for newer texinfo compatiblity
+    # fix curly brace escaping in eukleides.texi for newer texinfo compatibility
     ./texinfo-escape.patch
     (fetchpatch2 {
       url = "https://salsa.debian.org/georgesk/eukleides/-/raw/debian/1.5.4-6/debian/patches/fixes-for-gcc15.patch";
diff --git a/pkgs/by-name/fa/farstream/package.nix b/pkgs/by-name/fa/farstream/package.nix
index 9f4e651c82af..891018437445 100644
--- a/pkgs/by-name/fa/farstream/package.nix
+++ b/pkgs/by-name/fa/farstream/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://www.freedesktop.org/wiki/Software/Farstream";
-    description = "Audio/Video Communications Framework formely known as farsight";
+    description = "Audio/Video Communications Framework formerly known as farsight";
     platforms = lib.platforms.unix;
     license = lib.licenses.lgpl21;
   };
diff --git a/pkgs/by-name/fa/fast-cli-zig/package.nix b/pkgs/by-name/fa/fast-cli-zig/package.nix
index fa512842d3c2..a245cc4ab911 100644
--- a/pkgs/by-name/fa/fast-cli-zig/package.nix
+++ b/pkgs/by-name/fa/fast-cli-zig/package.nix
@@ -5,7 +5,7 @@
   zig_0_15,
 }:
 stdenv.mkDerivation (finalAttrs: {
-  # fast-cli existed, was removed as noted in aliasses.nix on 2025-11-17. Consider to rename this package after 1 to 2 releases of nixos
+  # fast-cli existed, was removed as noted in aliases.nix on 2025-11-17. Consider to rename this package after 1 to 2 releases of nixos
   pname = "fast-cli-zig";
   version = "0.3.5";
 
diff --git a/pkgs/by-name/fi/fil-plugins/package.nix b/pkgs/by-name/fi/fil-plugins/package.nix
index d863acf2c78b..1c184c71e5ca 100644
--- a/pkgs/by-name/fi/fil-plugins/package.nix
+++ b/pkgs/by-name/fi/fil-plugins/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
       Each section has an active/bypass switch, frequency, bandwidth and gain controls.
       There is also a global bypass switch and gain control.
       The 2nd order resonant filters are implemented using a Mitra-Regalia style lattice filter.
-      All switches and controls are internally smoothed, so they can be used 'live' whithout any clicks or zipper noises.
+      All switches and controls are internally smoothed, so they can be used 'live' without any clicks or zipper noises.
       This should make this plugin a good candidate for use in systems that allow automation of plugin control ports, such as Ardour, or for stage use.
     '';
     homepage = "http://kokkinizita.linuxaudio.org/linuxaudio/ladspa/index.html";
diff --git a/pkgs/by-name/fi/firefox_decrypt/package.nix b/pkgs/by-name/fi/firefox_decrypt/package.nix
index 74b6c316de6c..86989c203f97 100644
--- a/pkgs/by-name/fi/firefox_decrypt/package.nix
+++ b/pkgs/by-name/fi/firefox_decrypt/package.nix
@@ -53,7 +53,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/unode/firefox_decrypt";
-    description = "Tool to extract passwords from profiles of Mozilla Firefox and derivates";
+    description = "Tool to extract passwords from profiles of Mozilla Firefox and derivatives";
     mainProgram = "firefox-decrypt";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/fl/flexibee/package.nix b/pkgs/by-name/fl/flexibee/package.nix
index 6ad85f01f161..5463c90e9b1c 100644
--- a/pkgs/by-name/fl/flexibee/package.nix
+++ b/pkgs/by-name/fl/flexibee/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    description = "Client for an accouting economic system";
+    description = "Client for an accounting economic system";
     homepage = "https://www.flexibee.eu/";
     license = lib.licenses.unfree;
     maintainers = [ lib.maintainers.mmahut ];
diff --git a/pkgs/by-name/fo/footswitch/package.nix b/pkgs/by-name/fo/footswitch/package.nix
index cb8dadb40690..bd1f6a1e0078 100644
--- a/pkgs/by-name/fo/footswitch/package.nix
+++ b/pkgs/by-name/fo/footswitch/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation {
   doInstallCheck = true;
 
   meta = {
-    description = "Command line utlities for programming PCsensor and Scythe foot switches";
+    description = "Command line utilities for programming PCsensor and Scythe foot switches";
     homepage = "https://github.com/rgerganov/footswitch";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/fr/frescobaldi/package.nix b/pkgs/by-name/fr/frescobaldi/package.nix
index b3a673bd85c8..a80c607834d4 100644
--- a/pkgs/by-name/fr/frescobaldi/package.nix
+++ b/pkgs/by-name/fr/frescobaldi/package.nix
@@ -56,7 +56,7 @@ python3Packages.buildPythonApplication rec {
       versions of LilyPond, automatically selects the correct version, Built-in
       LilyPond documentation browser and built-in User Guide, Smart
       layout-control functions like coloring specific objects in the PDF,
-      MusicXML import, Modern user iterface with configurable colors,
+      MusicXML import, Modern user interface with configurable colors,
       fonts and keyboard shortcuts
     '';
     license = lib.licenses.gpl2Plus;
diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index 024fdc31b76d..162e3d86f630 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -103,7 +103,7 @@ python3Packages.buildPythonApplication rec {
     # https://github.com/blakeblackshear/frigate/pull/22089
     ./proc-cmdline-strip.patch
 
-    # Fix more granular dtype resultion in Pandas 3.0
+    # Fix more granular dtype resolution in Pandas 3.0
     ./pandas3-compat.patch
   ];
 
diff --git a/pkgs/by-name/ga/gam/package.nix b/pkgs/by-name/ga/gam/package.nix
index f0cbf861b272..36aab3138bf9 100644
--- a/pkgs/by-name/ga/gam/package.nix
+++ b/pkgs/by-name/ga/gam/package.nix
@@ -47,7 +47,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   # Use XDG-ish dirs for configuration. These would otherwise be in the gam
   # package.
   #
-  # Using --run as `makeWapper` evaluates variables for --set and --set-default
+  # Using --run as `makeWrapper` evaluates variables for --set and --set-default
   # at build time and then single quotes the vars in the wrapper, thus they
   # wouldn't get expanded. But using --run allows setting default vars that are
   # evaluated on run and not during build time.
diff --git a/pkgs/by-name/ga/gaw/package.nix b/pkgs/by-name/ga/gaw/package.nix
index fc43efe26fbb..b259129bc24b 100644
--- a/pkgs/by-name/ga/gaw/package.nix
+++ b/pkgs/by-name/ga/gaw/package.nix
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "gaw";
     longDescription = ''
       Gaw is a software tool for displaying analog waveforms from
-      sampled datas, for example from the output of simulators or
+      sampled data, for example from the output of simulators or
       input from sound cards. Data can be imported to gaw using files,
       direct tcp/ip connection or directly from the sound card.
     '';
diff --git a/pkgs/by-name/gf/gfan/package.nix b/pkgs/by-name/gf/gfan/package.nix
index 8b6bce850f2f..e01e3d8d5b7c 100644
--- a/pkgs/by-name/gf/gfan/package.nix
+++ b/pkgs/by-name/gf/gfan/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
-    # On MacOS, we need to adress differences in int64_t types and remove the
+    # On macOS, we need to address differences in int64_t types and remove the
     # "experimental/" library and namespace prefixes as well as references to
     # std::execution.
     ./gfan-0.7-macos.patch
diff --git a/pkgs/by-name/gi/gildas/update.py b/pkgs/by-name/gi/gildas/update.py
index 7f832232326e..f12779b71387 100755
--- a/pkgs/by-name/gi/gildas/update.py
+++ b/pkgs/by-name/gi/gildas/update.py
@@ -80,7 +80,7 @@ def find_latest(srcVersions):
 
 def get_hash(srcVersion):
     """
-    Get the hash of a given source versionn
+    Get the hash of a given source version
 
     """
 
diff --git a/pkgs/by-name/gi/git-point/package.nix b/pkgs/by-name/gi/git-point/package.nix
index 75482bdd8d41..01b5028e4711 100644
--- a/pkgs/by-name/gi/git-point/package.nix
+++ b/pkgs/by-name/gi/git-point/package.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage {
 
   meta = {
     homepage = "https://github.com/Qyriad/git-point";
-    description = "Set arbitrary refs without shooting yourself in the foot, a procelain `git update-ref`";
+    description = "Set arbitrary refs without shooting yourself in the foot, a porcelain `git update-ref`";
     maintainers = [
       lib.maintainers.qyriad
       lib.maintainers.philiptaron
diff --git a/pkgs/by-name/gi/gitlab/package.nix b/pkgs/by-name/gi/gitlab/package.nix
index b66f2c495e03..3af7b1d3e715 100644
--- a/pkgs/by-name/gi/gitlab/package.nix
+++ b/pkgs/by-name/gi/gitlab/package.nix
@@ -123,7 +123,7 @@ let
             '';
           };
 
-          # GitLab publishes a Cargo.lock for gitlab_query_lanaguage that does not contain the `source` attribute
+          # GitLab publishes a Cargo.lock for gitlab_query_language that does not contain the `source` attribute
           # for the `glql` dependency. This is an intentional choice by them that is documented in the README.
           # This code refetches this hash and exposes the lockfile, so that it can be used in later stages.
           nativeBuildInputs = [ cargo ];
diff --git a/pkgs/by-name/gl/glusterfs/package.nix b/pkgs/by-name/gl/glusterfs/package.nix
index cbe98c3ffbac..2bf514005d8d 100644
--- a/pkgs/by-name/gl/glusterfs/package.nix
+++ b/pkgs/by-name/gl/glusterfs/package.nix
@@ -264,7 +264,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Distributed storage system";
     homepage = "https://www.gluster.org";
-    license = lib.licenses.lgpl3Plus; # dual licese: choice of lgpl3Plus or gpl2
+    license = lib.licenses.lgpl3Plus; # dual license: choice of lgpl3Plus or gpl2
     maintainers = [ lib.maintainers.raskin ];
     platforms = with lib.platforms; linux ++ freebsd;
   };
diff --git a/pkgs/by-name/gn/gnome-network-displays/package.nix b/pkgs/by-name/gn/gnome-network-displays/package.nix
index 57e2576d2b7d..0da97b37e2d9 100644
--- a/pkgs/by-name/gn/gnome-network-displays/package.nix
+++ b/pkgs/by-name/gn/gnome-network-displays/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     pipewire
     networkmanager
     json-glib
-    # Not stricly required according to configure phase log, but putting it
+    # Not strictly required according to configure phase log, but putting it
     # here adds gio modules to the GIO_EXTRA_MODULES environment variables - as
     # required for TLS. See https://github.com/NixOS/nixpkgs/issues/502092
     glib-networking
diff --git a/pkgs/by-name/go/go-motion/package.nix b/pkgs/by-name/go/go-motion/package.nix
index 4c246f4a7567..15591ac1166a 100644
--- a/pkgs/by-name/go/go-motion/package.nix
+++ b/pkgs/by-name/go/go-motion/package.nix
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
     longDescription = ''
       Motion is a tool that was designed to work with editors. It is providing
       contextual information for a given offset(option) from a file or
-      directory of files. Editors can use these informations to implement
+      directory of files. Editors can use this information to implement
       navigation, text editing, etc... that are specific to a Go source code.
 
       It's optimized and created to work with vim-go, but it's designed to work
diff --git a/pkgs/by-name/go/golex/package.nix b/pkgs/by-name/go/golex/package.nix
index ec8536e71b47..a761f4270316 100644
--- a/pkgs/by-name/go/golex/package.nix
+++ b/pkgs/by-name/go/golex/package.nix
@@ -27,7 +27,7 @@ buildGoModule (finalAttrs: {
   vendorHash = "sha256-Ig4cxZepvmI1EH0j2fuQ33jHOLWfS40UE+A4UHdo8oE=";
 
   meta = {
-    description = "Lex/flex like utility rendering .l formated data to Go source code";
+    description = "Lex/flex like utility rendering .l formatted data to Go source code";
     homepage = "https://pkg.go.dev/modernc.org/golex";
     license = lib.licenses.bsd3;
     mainProgram = "golex";
diff --git a/pkgs/by-name/go/gomuks-web/update.sh b/pkgs/by-name/go/gomuks-web/update.sh
index 20495a10f2fe..65ff23d36fe8 100755
--- a/pkgs/by-name/go/gomuks-web/update.sh
+++ b/pkgs/by-name/go/gomuks-web/update.sh
@@ -3,7 +3,7 @@
 
 set -euo pipefail
 
-# Fetch latest release infor
+# Fetch latest release info
 RELEASE=$(curl -sSL https://api.github.com/repos/tulir/gomuks/releases/latest | jq -r .name)
 
 if [ -z "$RELEASE" ]; then
diff --git a/pkgs/by-name/gp/gpredict/package.nix b/pkgs/by-name/gp/gpredict/package.nix
index e1e6d45f80a0..b17992240c64 100644
--- a/pkgs/by-name/gp/gpredict/package.nix
+++ b/pkgs/by-name/gp/gpredict/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "gpredict";
     longDescription = ''
       Gpredict is a real time satellite tracking and orbit prediction program
-      written using the GTK widgets. Gpredict is targetted mainly towards ham radio
+      written using the GTK widgets. Gpredict is targeted mainly towards ham radio
       operators but others interested in satellite tracking may find it useful as
       well. Gpredict uses the SGP4/SDP4 algorithms, which are compatible with the
       NORAD Keplerian elements.
diff --git a/pkgs/by-name/gp/gprolog/package.nix b/pkgs/by-name/gp/gprolog/package.nix
index 759bf35a104b..e9d884fb1ed8 100644
--- a/pkgs/by-name/gp/gprolog/package.nix
+++ b/pkgs/by-name/gp/gprolog/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
       interface, sockets,...).
 
       GNU Prolog also includes an efficient constraint solver over
-      Finite Domains (FD).  This opens contraint logic programming to
+      Finite Domains (FD).  This opens constraint logic programming to
       the user combining the power of constraint programming to the
       declarativity of logic programming.
     '';
diff --git a/pkgs/by-name/gp/gpx-animator/package.nix b/pkgs/by-name/gp/gpx-animator/package.nix
index f274e0304105..377e14cda03a 100644
--- a/pkgs/by-name/gp/gpx-animator/package.nix
+++ b/pkgs/by-name/gp/gpx-animator/package.nix
@@ -58,7 +58,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     longDescription = ''
       GPX Animator generates video from GPX files, it supports:
 
-      - Multiple GPX tracks with mutliple track segments
+      - Multiple GPX tracks with multiple track segments
       - Skipping idle parts
       - Configurable color, label, width and time offset per track
       - Configurable video size, fps and speedup or total video time
diff --git a/pkgs/by-name/gr/grisbi/package.nix b/pkgs/by-name/gr/grisbi/package.nix
index b18c398fb4d4..cdba1caa4d7b 100644
--- a/pkgs/by-name/gr/grisbi/package.nix
+++ b/pkgs/by-name/gr/grisbi/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Personnal accounting application";
+    description = "Personal accounting application";
     mainProgram = "grisbi";
     longDescription = ''
       Grisbi is an application written by French developers, so it perfectly
diff --git a/pkgs/by-name/gt/gtklock/package.nix b/pkgs/by-name/gt/gtklock/package.nix
index 1023ecefc11e..79f0842878f3 100644
--- a/pkgs/by-name/gt/gtklock/package.nix
+++ b/pkgs/by-name/gt/gtklock/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "GTK-based lockscreen for Wayland";
     longDescription = ''
       Important note: for gtklock to work you need to set "security.pam.services.gtklock = {};" manually.
-      Otherwise you'll lock youself out of desktop and unable to authenticate.
+      Otherwise you'll lock yourself out of desktop and unable to authenticate.
     ''; # Following  nixpkgs/pkgs/applications/window-managers/sway/lock.nix
     homepage = "https://github.com/jovanlanik/gtklock";
     license = lib.licenses.gpl3Only;
diff --git a/pkgs/by-name/he/hekatomb/package.nix b/pkgs/by-name/he/hekatomb/package.nix
index 64700ed42640..d11322875615 100644
--- a/pkgs/by-name/he/hekatomb/package.nix
+++ b/pkgs/by-name/he/hekatomb/package.nix
@@ -40,7 +40,7 @@ python3.pkgs.buildPythonApplication {
   ];
 
   meta = {
-    description = "Tool to connect to LDAP directory to retrieve informations";
+    description = "Tool to connect to LDAP directory to retrieve information";
     homepage = "https://github.com/ProcessusT/HEKATOMB";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
diff --git a/pkgs/by-name/hy/hyperscrypt-font/package.nix b/pkgs/by-name/hy/hyperscrypt-font/package.nix
index 69bf3da823f3..47796f5b42e0 100644
--- a/pkgs/by-name/hy/hyperscrypt-font/package.nix
+++ b/pkgs/by-name/hy/hyperscrypt-font/package.nix
@@ -37,7 +37,7 @@ stdenvNoCC.mkDerivation rec {
       the sacred lead of stained glass, the lead of print characters
       and the heavy metal. Despite its organic look inherited for the
       molted metal, Hyper Scrypt is based upon a rigorous grid,
-      allowing some neat alignements between shapes in multi lines
+      allowing some neat alignments between shapes in multi lines
       layouts.
     '';
     license = lib.licenses.ofl;
diff --git a/pkgs/by-name/ic/icecast/package.nix b/pkgs/by-name/ic/icecast/package.nix
index 94d50ecdcb8e..9c9659f86a80 100644
--- a/pkgs/by-name/ic/icecast/package.nix
+++ b/pkgs/by-name/ic/icecast/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
       It can be used to create an Internet radio station or a privately
       running jukebox and many things in between. It is very versatile
       in that new formats can be added relatively easily and supports
-      open standards for commuincation and interaction.
+      open standards for communication and interaction.
     '';
 
     homepage = "https://www.icecast.org";
diff --git a/pkgs/by-name/ic/iconic/package.nix b/pkgs/by-name/ic/iconic/package.nix
index 9bf12f4a5bf8..5193b6059e96 100644
--- a/pkgs/by-name/ic/iconic/package.nix
+++ b/pkgs/by-name/ic/iconic/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/youpie/Iconic";
-    description = "Easilly add images on top of folders";
+    description = "Easily add images on top of folders";
     mainProgram = "folder_icon";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/id/idevicerestore/package.nix b/pkgs/by-name/id/idevicerestore/package.nix
index 5174a524df2d..63a5154bfd86 100644
--- a/pkgs/by-name/id/idevicerestore/package.nix
+++ b/pkgs/by-name/id/idevicerestore/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
       restore of a firmware to a device.
 
       In general, upgrades and downgrades are possible, however subject to
-      availability of SHSH blobs from Apple for signing the firmare files.
+      availability of SHSH blobs from Apple for signing the firmware files.
 
       To restore a device to some firmware, simply run the following:
       $ sudo idevicerestore -l
diff --git a/pkgs/by-name/if/ifstat-legacy/package.nix b/pkgs/by-name/if/ifstat-legacy/package.nix
index 2661751510e2..b3e59dd11a0c 100644
--- a/pkgs/by-name/if/ifstat-legacy/package.nix
+++ b/pkgs/by-name/if/ifstat-legacy/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Report network interfaces bandwith just like vmstat/iostat do for other system counters - legacy version";
+    description = "Report network interfaces bandwidth just like vmstat/iostat do for other system counters - legacy version";
     homepage = "http://gael.roualland.free.fr/ifstat/";
     maintainers = with lib.maintainers; [ peterhoeg ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/in/intel-media-sdk/package.nix b/pkgs/by-name/in/intel-media-sdk/package.nix
index 12b89950abda..698b2f367477 100644
--- a/pkgs/by-name/in/intel-media-sdk/package.nix
+++ b/pkgs/by-name/in/intel-media-sdk/package.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
     ];
     knownVulnerabilities = [
       ''
-        End of life with various local privilege escalation vulnerabilites:
+        End of life with various local privilege escalation vulnerabilities:
           - CVE-2023-22656
           - CVE-2023-45221
           - CVE-2023-47169
diff --git a/pkgs/by-name/ip/iproute2mac/package.nix b/pkgs/by-name/ip/iproute2mac/package.nix
index d5f521081b6a..daabd52b3ce8 100644
--- a/pkgs/by-name/ip/iproute2mac/package.nix
+++ b/pkgs/by-name/ip/iproute2mac/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/brona/iproute2mac";
-    description = "CLI wrapper for basic network utilites on Mac OS X inspired with iproute2 on Linux systems - ip command";
+    description = "CLI wrapper for basic network utilities on Mac OS X inspired with iproute2 on Linux systems - ip command";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jiegec ];
     platforms = lib.platforms.darwin;
diff --git a/pkgs/by-name/ip/ipv6calc/package.nix b/pkgs/by-name/ip/ipv6calc/package.nix
index 4b9cc9d6a144..fa460738f960 100644
--- a/pkgs/by-name/ip/ipv6calc/package.nix
+++ b/pkgs/by-name/ip/ipv6calc/package.nix
@@ -62,11 +62,11 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Calculate/manipulate (not only) IPv6 addresses";
     longDescription = ''
       ipv6calc is a small utility to manipulate (not only) IPv6 addresses and
-      is able to do other tricky things. Intentions were convering a given
-      IPv6 address into compressed format, convering a given IPv6 address into
+      is able to do other tricky things. Intentions were converting a given
+      IPv6 address into compressed format, converting a given IPv6 address into
       the same format like shown in /proc/net/if_inet6 and (because it was not
       difficult) migrating the Perl program ip6_int into.
-      Now only one utiltity is needed to do a lot.
+      Now only one utility is needed to do a lot.
     '';
     homepage = "http://www.deepspace6.net/projects/ipv6calc.html";
     license = lib.licenses.gpl2Only;
diff --git a/pkgs/by-name/ir/iro/package.nix b/pkgs/by-name/ir/iro/package.nix
index 72ec6d88adbf..ee000a5de393 100644
--- a/pkgs/by-name/ir/iro/package.nix
+++ b/pkgs/by-name/ir/iro/package.nix
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage {
   cargoHash = "sha256-7QAhgUI6Pu0iqE6JyfYI4x3O/XTDb8B1Sy3hw9EVMYo=";
 
   meta = {
-    description = "CLI tool to convet Hex color code or RGB to color code, RGB, HSL and color name";
+    description = "CLI tool to convert Hex color code or RGB to color code, RGB, HSL and color name";
     homepage = "https://github.com/kyoheiu/iro";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ airrnot ];
diff --git a/pkgs/by-name/ir/irpf/package.nix b/pkgs/by-name/ir/irpf/package.nix
index a965cada07ee..ff9cadd6b702 100644
--- a/pkgs/by-name/ir/irpf/package.nix
+++ b/pkgs/by-name/ir/irpf/package.nix
@@ -86,9 +86,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Brazillian government application for reporting income tax";
+    description = "Brazilian government application for reporting income tax";
     longDescription = ''
-      Brazillian government application for reporting income tax.
+      Brazilian government application for reporting income tax.
 
       IRFP - Imposto de Renda Pessoa Física - Receita Federal do Brasil.
     '';
diff --git a/pkgs/by-name/it/itools/package.nix b/pkgs/by-name/it/itools/package.nix
index e56b771274ec..9b685dd2935e 100644
--- a/pkgs/by-name/it/itools/package.nix
+++ b/pkgs/by-name/it/itools/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
       The itools package is a set of user friendly applications utilizing Arabeyes' ITL library.
 
       The package addresses two main areas - hijri date and prayertime calculation. The package
-      is envisioned to mimick the development of the underlying ITL library and is meant to
+      is envisioned to mimic the development of the underlying ITL library and is meant to
       always give the end-user a simple means to access its functions.
     '';
     homepage = "https://www.arabeyes.org/ITL";
diff --git a/pkgs/by-name/iw/iw4x-launcher/package.nix b/pkgs/by-name/iw/iw4x-launcher/package.nix
index d7723f8e3b73..d7299c441901 100644
--- a/pkgs/by-name/iw/iw4x-launcher/package.nix
+++ b/pkgs/by-name/iw/iw4x-launcher/package.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Official launcher for the IW4x mod";
-    longDescription = "IW4x allows you to relive Call of Duty: Modern Warfare 2 (2009) in a secure environment with expanded modding capabilites";
+    longDescription = "IW4x allows you to relive Call of Duty: Modern Warfare 2 (2009) in a secure environment with expanded modding capabilities";
     homepage = "https://iw4x.io";
     downloadPage = "https://github.com/iw4x/launcher";
     changelog = "https://github.com/iw4x/launcher/releases/tag/v${finalAttrs.version}";
diff --git a/pkgs/by-name/je/jellycli/package.nix b/pkgs/by-name/je/jellycli/package.nix
index 60c597431132..bcef8b48bd6b 100644
--- a/pkgs/by-name/je/jellycli/package.nix
+++ b/pkgs/by-name/je/jellycli/package.nix
@@ -31,7 +31,7 @@ buildGoModule (finalAttrs: {
     description = "Jellyfin terminal client";
     longDescription = ''
       Terminal music player, works with Jellyfin (>= 10.6) , Emby (>= 4.4), and
-      Subsonic comptabile servers (API >= 1.16), e.g., Navidrome.
+      Subsonic compatible servers (API >= 1.16), e.g., Navidrome.
     '';
     homepage = "https://github.com/tryffel/jellycli";
     license = lib.licenses.gpl3Plus;
diff --git a/pkgs/by-name/jf/jffi/package.nix b/pkgs/by-name/jf/jffi/package.nix
index 8e8b03cba33e..35d9bd67e455 100644
--- a/pkgs/by-name/jf/jffi/package.nix
+++ b/pkgs/by-name/jf/jffi/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ libffi ];
 
-  # The pkg-config script in the build.xml doesn't work propery
+  # The pkg-config script in the build.xml doesn't work properly
   # set the lib path manually to work around this.
   env.LIBFFI_LIBS = "${libffi}/lib/libffi${stdenv.hostPlatform.extensions.sharedLibrary}";
   env.ANT_ARGS = "-Duse.system.libffi=1";
diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
index edf9b16ec356..762562f1c7b3 100644
--- a/pkgs/by-name/jq/jq/package.nix
+++ b/pkgs/by-name/jq/jq/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = lib.optionals stdenv.hostPlatform.is32bit [
     # needed because epoch conversion test here is right at the end of 32 bit integer space
     # See also: https://github.com/jqlang/jq/blob/859a8073ee8a21f2133154eea7c2bd5e0d60837f/tests/optional.test#L15-L18
-    # "-D_TIME_BITS=64 -D_FILE_OFFSET_BITS=64" would be preferrable, but breaks with dynamic linking,
+    # "-D_TIME_BITS=64 -D_FILE_OFFSET_BITS=64" would be preferable, but breaks with dynamic linking,
     # unless done globally in stdenv for all of 32 bit.
     ./disable-end-of-epoch-conversion-test.patch
   ];
diff --git a/pkgs/by-name/ka/kahip/package.nix b/pkgs/by-name/ka/kahip/package.nix
index 463b8af72831..9c288e465d9d 100644
--- a/pkgs/by-name/ka/kahip/package.nix
+++ b/pkgs/by-name/ka/kahip/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional pythonSupport python3Packages.pybind11
   ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
-  # create meta package providing dist-info for python3Pacakges.kahip that common cmake build does not do
+  # create meta package providing dist-info for python3Packages.kahip that common cmake build does not do
   propagatedBuildInputs = lib.optional pythonSupport (
     python3Packages.mkPythonMetaPackage {
       inherit (finalAttrs) pname version meta;
diff --git a/pkgs/by-name/ka/kapacitor/package.nix b/pkgs/by-name/ka/kapacitor/package.nix
index edc76575327e..9d224f7ed856 100644
--- a/pkgs/by-name/ka/kapacitor/package.nix
+++ b/pkgs/by-name/ka/kapacitor/package.nix
@@ -24,7 +24,7 @@ let
       # This fixes a linting error due to an unneeded call to `.clone()`
       # that gets enforced by a strict `deny(warnings)` build config.
       # This is already fixed with newer versions of `libflux`, but it
-      # has been changed in a giant commit with a lot of autmated changes:
+      # has been changed in a giant commit with a lot of automated changes:
       # https://github.com/influxdata/flux/commit/e7f7023848929e16ad5bd3b41d217847bd4fd72b#diff-96572e971d9e19b54290a434debbf7db054b21c9ce19035159542756ffb8ab87
       #
       # Can be removed as soon as kapacitor depends on a newer version of `libflux`, cf:
diff --git a/pkgs/by-name/ka/kardolus-chatgpt-cli/package.nix b/pkgs/by-name/ka/kardolus-chatgpt-cli/package.nix
index eb70ae1b713e..7887a79e0ee6 100644
--- a/pkgs/by-name/ka/kardolus-chatgpt-cli/package.nix
+++ b/pkgs/by-name/ka/kardolus-chatgpt-cli/package.nix
@@ -6,7 +6,7 @@
 }:
 
 buildGoModule (finalAttrs: {
-  # "chatgpt-cli" is taken by another package with the same upsteam name.
+  # "chatgpt-cli" is taken by another package with the same upstream name.
   # To keep "pname" and "package attribute name" identical, the owners name (kardolus) gets prefixed as identifier.
   pname = "kardolus-chatgpt-cli";
   version = "1.11.0";
diff --git a/pkgs/by-name/kc/kcov/package.nix b/pkgs/by-name/kc/kcov/package.nix
index 32541b7c3c39..9a6bd030a7a6 100644
--- a/pkgs/by-name/kc/kcov/package.nix
+++ b/pkgs/by-name/kc/kcov/package.nix
@@ -77,7 +77,7 @@ let
         Kcov is a code coverage tester for compiled programs, Python
         scripts and shell scripts. It allows collecting code coverage
         information from executables without special command-line
-        arguments, and continuosly produces output from long-running
+        arguments, and continuously produces output from long-running
         applications.
       '';
 
diff --git a/pkgs/by-name/ke/keama/package.nix b/pkgs/by-name/ke/keama/package.nix
index 76456ef05e98..766ed518d92c 100644
--- a/pkgs/by-name/ke/keama/package.nix
+++ b/pkgs/by-name/ke/keama/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    description = "Kea Migration Assistent";
+    description = "Kea Migration Assistant";
 
     longDescription = ''
       Kea migration assistant is an experimental tool that reads a ISC DHCP server
diff --git a/pkgs/by-name/kh/khronos/package.nix b/pkgs/by-name/kh/khronos/package.nix
index c7b58843a699..04d3d8b75976 100644
--- a/pkgs/by-name/kh/khronos/package.nix
+++ b/pkgs/by-name/kh/khronos/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    description = "Track each task's time in a simple inobtrusive way";
+    description = "Track each task's time in a simple unobtrusive way";
     homepage = "https://github.com/lainsce/khronos";
     maintainers = with lib.maintainers; [ xiorcale ];
     teams = [ lib.teams.pantheon ];
diff --git a/pkgs/by-name/ki/kicad/update.sh b/pkgs/by-name/ki/kicad/update.sh
index 8bf28d8e6d47..4d0fae3d4c1a 100755
--- a/pkgs/by-name/ki/kicad/update.sh
+++ b/pkgs/by-name/ki/kicad/update.sh
@@ -22,7 +22,7 @@ export TMPDIR=/tmp
 # support parallel instances for each pname
 #   currently risks reusing old data
 # no getting around manually checking if the build product works...
-# if there is, default to commiting?
+# if there is, default to committing?
 #   won't work when running in parallel?
 # remove items left in /nix/store?
 # reuse hashes of already checked revs (to avoid redownloading testing's packages3d)
diff --git a/pkgs/by-name/ki/kirc/package.nix b/pkgs/by-name/ki/kirc/package.nix
index 802b2c9f071e..2a23274d8ddc 100644
--- a/pkgs/by-name/ki/kirc/package.nix
+++ b/pkgs/by-name/ki/kirc/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       It features:
       - No dependencies other than a C99 compiler.
-      - Simple Authentication and Security Layer (SASL) procotol support.
+      - Simple Authentication and Security Layer (SASL) protocol support.
       - Client-to-client (CTCP) protocol support.
       - Transport Layer Security (TLS) protocol support (via external
         utilities).
diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index f64b20b0cc17..060f4a37ff83 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -177,7 +177,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   # Only Ladybird and WebContent need wrapped, if Qt is enabled.
-  # On linux we end up wraping some non-Qt apps, like headless-browser.
+  # On linux we end up wrapping some non-Qt apps, like headless-browser.
   dontWrapQtApps = stdenv.hostPlatform.isDarwin;
 
   passthru.tests = {
diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
index 6584ead2daa5..8d06bc89d59c 100644
--- a/pkgs/by-name/la/lasuite-docs/package.nix
+++ b/pkgs/by-name/la/lasuite-docs/package.nix
@@ -50,7 +50,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   sourceRoot = "${finalAttrs.src.name}/src/backend";
 
   patches = [
-    # Support configuration throught environment variables for SECURE_*
+    # Support configuration through environment variables for SECURE_*
     ./secure_settings.patch
   ];
 
diff --git a/pkgs/by-name/la/lasuite-drive/package.nix b/pkgs/by-name/la/lasuite-drive/package.nix
index 24953084a2b8..59d643744213 100644
--- a/pkgs/by-name/la/lasuite-drive/package.nix
+++ b/pkgs/by-name/la/lasuite-drive/package.nix
@@ -41,7 +41,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
   sourceRoot = "${finalAttrs.src.name}/src/backend";
 
   patches = [
-    # Support configuration throught environment variables for SECURE_*
+    # Support configuration through environment variables for SECURE_*
     ./secure_settings.patch
     # Fix some build fields on pyproject
     ./pyproject_build.patch
diff --git a/pkgs/by-name/la/lasuite-meet/package.nix b/pkgs/by-name/la/lasuite-meet/package.nix
index efb0ab1e6b5e..7046e9ab7705 100644
--- a/pkgs/by-name/la/lasuite-meet/package.nix
+++ b/pkgs/by-name/la/lasuite-meet/package.nix
@@ -40,7 +40,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
   sourceRoot = "${finalAttrs.src.name}/src/backend";
 
   patches = [
-    # Support configuration throught environment variables for SECURE_*
+    # Support configuration through environment variables for SECURE_*
     ./secure_settings.patch
   ];
 
diff --git a/pkgs/by-name/li/libdatovka/package.nix b/pkgs/by-name/li/libdatovka/package.nix
index cb23eb4626af..c0900c2922d5 100644
--- a/pkgs/by-name/li/libdatovka/package.nix
+++ b/pkgs/by-name/li/libdatovka/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    description = "Client library for accessing SOAP services of Czech government-provided Databox infomation system";
+    description = "Client library for accessing SOAP services of Czech government-provided Databox information system";
     homepage = "https://gitlab.nic.cz/datovka/libdatovka";
     license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.ovlach ];
diff --git a/pkgs/by-name/li/libe57format/package.nix b/pkgs/by-name/li/libe57format/package.nix
index be54d811b64a..b52b0336cc5a 100644
--- a/pkgs/by-name/li/libe57format/package.nix
+++ b/pkgs/by-name/li/libe57format/package.nix
@@ -87,6 +87,6 @@ stdenv.mkDerivation (finalAttrs: {
       chpatrick
       nh2
     ];
-    platforms = lib.platforms.linux; # because of the .so buiding in `postInstall` above
+    platforms = lib.platforms.linux; # because of the .so building in `postInstall` above
   };
 })
diff --git a/pkgs/by-name/li/libisds/package.nix b/pkgs/by-name/li/libisds/package.nix
index 47f14612464c..1a99cb241907 100644
--- a/pkgs/by-name/li/libisds/package.nix
+++ b/pkgs/by-name/li/libisds/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=deprecated-declarations" ];
 
   meta = {
-    description = "Client library for accessing SOAP services of Czech government-provided Databox infomation system";
+    description = "Client library for accessing SOAP services of Czech government-provided Databox information system";
     homepage = "http://xpisar.wz.cz/libisds/";
     license = lib.licenses.lgpl3;
     maintainers = [ lib.maintainers.mmahut ];
diff --git a/pkgs/by-name/li/libnice/package.nix b/pkgs/by-name/li/libnice/package.nix
index 8551229f2208..a946663f2f4c 100644
--- a/pkgs/by-name/li/libnice/package.nix
+++ b/pkgs/by-name/li/libnice/package.nix
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://gitlab.freedesktop.org/libnice/libnice/-/blob/${finalAttrs.version}/NEWS";
     description = "GLib ICE implementation";
     longDescription = ''
-      Libnice is an implementation of the IETF's Interactice Connectivity
+      Libnice is an implementation of the IETF's Interactive Connectivity
       Establishment (ICE) standard (RFC 5245) and the Session Traversal
       Utilities for NAT (STUN) standard (RFC 5389).
 
diff --git a/pkgs/by-name/li/libtelnet/package.nix b/pkgs/by-name/li/libtelnet/package.nix
index b2243d30113a..42dc062400d3 100644
--- a/pkgs/by-name/li/libtelnet/package.nix
+++ b/pkgs/by-name/li/libtelnet/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
   buildInputs = [ zlib ];
 
   meta = {
-    description = "Simple RFC-complient TELNET implementation as a C library";
+    description = "Simple RFC-compliant TELNET implementation as a C library";
     homepage = "https://github.com/seanmiddleditch/libtelnet";
     license = lib.licenses.publicDomain;
     maintainers = [ lib.maintainers.tomberek ];
diff --git a/pkgs/by-name/li/libwtk-sdl2/package.nix b/pkgs/by-name/li/libwtk-sdl2/package.nix
index 41bb6d85ca6a..e6fb96712722 100644
--- a/pkgs/by-name/li/libwtk-sdl2/package.nix
+++ b/pkgs/by-name/li/libwtk-sdl2/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    description = "Simplistic SDL2 GUI framework in early developement";
+    description = "Simplistic SDL2 GUI framework in early development";
     mainProgram = "libwtk-sdl2-test";
     homepage = "https://github.com/muesli4/libwtk-sdl2";
     # See: https://github.com/muesli4/mpd-touch-screen-gui/tree/master/LICENSES
diff --git a/pkgs/by-name/li/libxcb-util/package.nix b/pkgs/by-name/li/libxcb-util/package.nix
index b1239bdb4bfd..136c827b0f95 100644
--- a/pkgs/by-name/li/libxcb-util/package.nix
+++ b/pkgs/by-name/li/libxcb-util/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "XCB utility libraries";
     longDescription = ''
       The XCB util modules provides a number of libraries which sit on top of libxcb, the core
-      X protocol library, and some of the extension libraries. These experimental libraries provid
+      X protocol library, and some of the extension libraries. These experimental libraries provide
       convenience functions and interfaces which make the raw X protocol more usable. Some of the
       libraries also provide client-side code which is not strictly part of the X protocol but which
       have traditionally been provided by Xlib.
diff --git a/pkgs/by-name/li/litemdview/package.nix b/pkgs/by-name/li/litemdview/package.nix
index 1a3a0ba8337d..a0d7b04e88e5 100644
--- a/pkgs/by-name/li/litemdview/package.nix
+++ b/pkgs/by-name/li/litemdview/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://codeberg.org/g0tsu/litemdview";
     description = "Suckless markdown viewer";
     longDescription = ''
-      LiteMDview is a lightweight, extremely fast markdown viewer with lots of useful features. One of them is ability to use your prefered text editor to edit markdown files, every time you save the file, litemdview reloads those changes (I call it live-reload). It has a convinient navigation through local directories, has support for a basic "git-like" folders hierarchy as well as vimwiki projects.
+      LiteMDview is a lightweight, extremely fast markdown viewer with lots of useful features. One of them is ability to use your preferred text editor to edit markdown files, every time you save the file, litemdview reloads those changes (I call it live-reload). It has a convenient navigation through local directories, has support for a basic "git-like" folders hierarchy as well as vimwiki projects.
 
       Features:
 
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
         - Does not use any of those bloated gecko(servo)-blink engines
         - Lightweight and fast
         - Live reload
-        - Convinient key bindings
+        - Convenient key bindings
         - Supports text zooming
         - Supports images
         - Supports links
diff --git a/pkgs/by-name/ll/lldpd/package.nix b/pkgs/by-name/ll/lldpd/package.nix
index 8b2409643123..d3f4f92ee20c 100644
--- a/pkgs/by-name/ll/lldpd/package.nix
+++ b/pkgs/by-name/ll/lldpd/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "802.1ab implementation (LLDP) to help you locate neighbors of all your equipments";
+    description = "802.1ab implementation (LLDP) to help you locate neighbors of all your equipment";
     homepage = "https://lldpd.github.io/";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [ fpletz ];
diff --git a/pkgs/by-name/lo/local-ai/package.nix b/pkgs/by-name/lo/local-ai/package.nix
index 7665a69e28d4..68c97ea454ca 100644
--- a/pkgs/by-name/lo/local-ai/package.nix
+++ b/pkgs/by-name/lo/local-ai/package.nix
@@ -433,7 +433,7 @@ let
 
     proxyVendor = true;
 
-    # should be passed as makeFlags, but build system failes with strings
+    # should be passed as makeFlags, but build system fails with strings
     # containing spaces
     env.GO_TAGS = builtins.concatStringsSep " " GO_TAGS;
 
@@ -471,8 +471,8 @@ let
       runHook postInstall
     '';
 
-    # patching rpath with patchelf doens't work. The executable
-    # raises an segmentation fault
+    # patching rpath with patchelf doesn't work. The executable
+    # raises a segmentation fault
     postFixup =
       let
         LD_LIBRARY_PATH =
diff --git a/pkgs/by-name/lu/lubelogger/package.nix b/pkgs/by-name/lu/lubelogger/package.nix
index 9b860480c5a6..f9fb1095c714 100644
--- a/pkgs/by-name/lu/lubelogger/package.nix
+++ b/pkgs/by-name/lu/lubelogger/package.nix
@@ -32,7 +32,7 @@ buildDotnetModule rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Vehicle service records and maintainence tracker";
+    description = "Vehicle service records and maintenance tracker";
     longDescription = ''
       A self-hosted, open-source, unconventionally-named vehicle maintenance records and fuel mileage tracker.
     '';
diff --git a/pkgs/by-name/ma/macdylibbundler/package.nix b/pkgs/by-name/ma/macdylibbundler/package.nix
index 10af2eae3486..aac41b58af10 100644
--- a/pkgs/by-name/ma/macdylibbundler/package.nix
+++ b/pkgs/by-name/ma/macdylibbundler/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
       .dylibs as easy as possible. It automatically determines which dylibs are
       needed by your program, copies these libraries inside the app bundle, and
       fixes both them and the executable to be ready for distribution... all
-      this with a single command on the teminal! It will also work if your
+      this with a single command on the terminal! It will also work if your
       program uses plug-ins that have dependencies too.
     '';
     homepage = "https://github.com/auriamg/macdylibbundler";
diff --git a/pkgs/by-name/ma/man-pages/package.nix b/pkgs/by-name/ma/man-pages/package.nix
index 88566c5cc3f7..041f33db37dc 100644
--- a/pkgs/by-name/ma/man-pages/package.nix
+++ b/pkgs/by-name/ma/man-pages/package.nix
@@ -15,8 +15,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "6.18";
 
   # `man` is first: most people installing `man-pages` want man pages.
-  # The binaries could be split to a seperate package (as upstream suggests),
-  # but storing in a seperate not-installed-by-default output is easier,
+  # The binaries could be split to a separate package (as upstream suggests),
+  # but storing in a separate not-installed-by-default output is easier,
   # and has a similar effect.
   outputs = [
     "man"
diff --git a/pkgs/by-name/ma/maskprocessor/package.nix b/pkgs/by-name/ma/maskprocessor/package.nix
index 08265f683b2f..1f9843bba0b6 100644
--- a/pkgs/by-name/ma/maskprocessor/package.nix
+++ b/pkgs/by-name/ma/maskprocessor/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/hashcat/maskprocessor";
-    description = "High-Performance word generator with a per-position configureable charset";
+    description = "High-Performance word generator with a per-position configurable charset";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     changelog = "https://github.com/hashcat/maskprocessor/releases/tag/v${finalAttrs.version}";
diff --git a/pkgs/by-name/ma/matter-compiler/package.nix b/pkgs/by-name/ma/matter-compiler/package.nix
index 5d17568e92be..169232621efa 100644
--- a/pkgs/by-name/ma/matter-compiler/package.nix
+++ b/pkgs/by-name/ma/matter-compiler/package.nix
@@ -13,8 +13,8 @@ bundlerApp {
 
   meta = {
     description = ''
-      Matter Compiler is a API Blueprint AST Media Types to API Blueprint conversion tool.
-      It composes an API blueprint from its serialzed AST media-type.
+      Matter Compiler is an API Blueprint AST Media Types to API Blueprint conversion tool.
+      It composes an API blueprint from its serialized AST media-type.
     '';
     homepage = "https://github.com/apiaryio/matter_compiler/";
     license = lib.licenses.mit;
diff --git a/pkgs/by-name/mf/mfaktc/package.nix b/pkgs/by-name/mf/mfaktc/package.nix
index 1832d5cead95..976a4af5073b 100644
--- a/pkgs/by-name/mf/mfaktc/package.nix
+++ b/pkgs/by-name/mf/mfaktc/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Trial Factoring program using CUDA for GIMPS";
     longDescription = ''
-      CUDA Program for trial factoring Mersenne primes. Intented for use with GIMPS through autoprimenet.py.
+      CUDA Program for trial factoring Mersenne primes. Intended for use with GIMPS through autoprimenet.py.
       Note that the mfaktc.ini file, which is in $out/share, must be symlinked to your working directory.
     '';
     homepage = "https://github.com/primesearch/mfaktc";
diff --git a/pkgs/by-name/mi/miktex/package.nix b/pkgs/by-name/mi/miktex/package.nix
index b8d2d2edf67c..c889d8827fbe 100644
--- a/pkgs/by-name/mi/miktex/package.nix
+++ b/pkgs/by-name/mi/miktex/package.nix
@@ -104,12 +104,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./startup-config-support-nix-store.patch
-    # Miktex will search exectables in "GetMyPrefix(true)/bin".
+    # Miktex will search executables in "GetMyPrefix(true)/bin".
     # The path evaluate to "/usr/bin" in FHS style linux distribution,
     # compared to "/nix/store/.../bin" in NixOS.
     # As a result, miktex will fail to find e.g. 'pkexec','ksudo','gksu'
     # under /run/wrappers/bin in NixOS.
-    # We fix this by adding the PATH environment variable to exectables' search path.
+    # We fix this by adding the PATH environment variable to executables' search path.
     ./find-exectables-in-path.patch
   ];
 
diff --git a/pkgs/by-name/mi/minecraft-server/update.py b/pkgs/by-name/mi/minecraft-server/update.py
index de4c9339c576..6b5678650a58 100755
--- a/pkgs/by-name/mi/minecraft-server/update.py
+++ b/pkgs/by-name/mi/minecraft-server/update.py
@@ -67,7 +67,7 @@ class Version(DataClassJsonMixin):
         """
         If the version has a server download available, return the Download
         object for the server download. If the version does not have a server
-        download avilable, return None.
+        download available, return None.
         """
         downloads = self.get_downloads()
         if "server" in downloads:
@@ -240,7 +240,7 @@ def generate_commit(
     if len(actions) == 1:
         commit_message = commit_body_lines[0]
 
-        # the body should only be the release notes to avoid repeatition
+        # the body should only be the release notes to avoid repetition
         # if the release notes don't exist this will be blank
         commit_body = "\n".join(commit_body_lines[1:]).strip()
     else:
diff --git a/pkgs/by-name/mi/miriway/package.nix b/pkgs/by-name/mi/miriway/package.nix
index 46a42e22bd32..b04e904db8bf 100644
--- a/pkgs/by-name/mi/miriway/package.nix
+++ b/pkgs/by-name/mi/miriway/package.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       At the core of Miriway is miriway-shell, a Mir based Wayland compositor that provides:
 
-      - A "floating windows" window managament policy;
+      - A "floating windows" window management policy;
       - Support for Wayland (and via Xwayland) X11 applications;
       - Dynamic workspaces;
       - Additional Wayland support for "shell components" such as panels and docs; and,
diff --git a/pkgs/by-name/mo/mobsql/package.nix b/pkgs/by-name/mo/mobsql/package.nix
index 4d32a2d0d85e..af5db21d1715 100644
--- a/pkgs/by-name/mo/mobsql/package.nix
+++ b/pkgs/by-name/mo/mobsql/package.nix
@@ -40,7 +40,7 @@ buildGoModule (finalAttrs: {
       source GTFS feed archives into a SQLite database.
       Its internal SQLite schema mirrors GTFS's spec but adds a feed_id field
       to each table (thus allowing multiple feeds to be loaded
-      to the database simulatenously).
+      to the database simultaneously).
     '';
     homepage = "https://git.sr.ht/~mil/mobsql";
     license = lib.licenses.gpl3Plus;
diff --git a/pkgs/by-name/ms/msedit/package.nix b/pkgs/by-name/ms/msedit/package.nix
index e92a75b23d58..4606cf1318e1 100644
--- a/pkgs/by-name/ms/msedit/package.nix
+++ b/pkgs/by-name/ms/msedit/package.nix
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   }
   // lib.optionalAttrs stdenv.hostPlatform.isLinux {
     # https://github.com/microsoft/edit/releases/tag/v2.0.0
-    # see section 'Additonal notes to Building & Packaging
+    # see section 'Additional notes to Building & Packaging
     EDIT_CFG_ICUUC_SONAME = "${lib.getLib icu76}/lib/libicuuc.so.76";
     EDIT_CFG_ICUI18N_SONAME = "${lib.getLib icu76}/lib/libicui18n.so.76";
     EDIT_CFG_ICU_RENAMING_VERSION = 76;
diff --git a/pkgs/by-name/mv/mvapich/package.nix b/pkgs/by-name/mv/mvapich/package.nix
index cd0081708930..be7e3a61085a 100644
--- a/pkgs/by-name/mv/mvapich/package.nix
+++ b/pkgs/by-name/mv/mvapich/package.nix
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-device=ch4:ofi"
   ];
 
-  doCheck = false; # requries bindir/bin/mpicc before install is run
+  doCheck = false; # requires bindir/bin/mpicc before install is run
 
   postInstall = ''
     for e in mpif77 mpif90 mpifort mpichversion mpic++ mpicxx mpicc mpivars; do
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-documents/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-documents/package.nix
index 3ecc5ebc286e..2110755a3b77 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-documents/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-documents/package.nix
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "netbox_documents" ];
 
   meta = {
-    description = "Plugin designed to faciliate the storage of site, circuit, device type and device specific documents within NetBox";
+    description = "Plugin designed to facilitate the storage of site, circuit, device type and device specific documents within NetBox";
     homepage = "https://github.com/jasonyates/netbox-documents";
     changelog = "https://github.com/jasonyates/netbox-documents/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-plugin-prometheus-sd/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-plugin-prometheus-sd/package.nix
index a6b0084eb39c..b5596ff7a7a7 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-plugin-prometheus-sd/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-plugin-prometheus-sd/package.nix
@@ -48,7 +48,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "netbox_prometheus_sd" ];
 
   meta = {
-    description = "Netbox plugin to provide Netbox entires to Prometheus HTTP service discovery";
+    description = "Netbox plugin to provide Netbox entries to Prometheus HTTP service discovery";
     homepage = "https://github.com/FlxPeters/netbox-plugin-prometheus-sd";
     changelog = "https://github.com/FlxPeters/netbox-plugin-prometheus-sd/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
diff --git a/pkgs/by-name/ni/nitrokey-app2/package.nix b/pkgs/by-name/ni/nitrokey-app2/package.nix
index 6dc5284cfe4b..fc9b2c6b2f83 100644
--- a/pkgs/by-name/ni/nitrokey-app2/package.nix
+++ b/pkgs/by-name/ni/nitrokey-app2/package.nix
@@ -61,7 +61,7 @@ python3Packages.buildPythonApplication rec {
     install -Dm755 meta/nk-app2.png $out/share/icons/hicolor/128x128/apps/com.nitrokey.nitrokey-app2.png
   '';
 
-  # wrapQtApps only wrapps binary files and normally skips python programs.
+  # wrapQtApps only wraps binary files and normally skips python programs.
   # Manually pass the qtWrapperArgs from wrapQtAppsHook to wrap python programs.
   preFixup = ''
     makeWrapperArgs+=("''${qtWrapperArgs[@]}")
diff --git a/pkgs/by-name/ni/nix-weather/package.nix b/pkgs/by-name/ni/nix-weather/package.nix
index 00f904a9144d..48ab325dc19f 100644
--- a/pkgs/by-name/ni/nix-weather/package.nix
+++ b/pkgs/by-name/ni/nix-weather/package.nix
@@ -59,7 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Check Cache Availablility of NixOS Configurations";
+    description = "Check Cache Availability of NixOS Configurations";
     longDescription = ''
       Fast rust tool to check availability of your entire system in caches. It
       so to speak "checks the weather" before going to update. Useful for
diff --git a/pkgs/by-name/nl/nload/package.nix b/pkgs/by-name/nl/nload/package.nix
index 173961965938..4a965b55effb 100644
--- a/pkgs/by-name/nl/nload/package.nix
+++ b/pkgs/by-name/nl/nload/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
       nload is a console application which monitors network traffic and
       bandwidth usage in real time. It visualizes the in- and outgoing traffic
       using two graphs and provides additional info like total amount of
-      transfered data and min/max network usage.
+      transferred data and min/max network usage.
     '';
     homepage = "https://www.roland-riegel.de/nload/index.html";
     license = lib.licenses.gpl2;
diff --git a/pkgs/by-name/no/noctalia-qs/package.nix b/pkgs/by-name/no/noctalia-qs/package.nix
index f11d123ae1ba..9e0dd1ab1125 100644
--- a/pkgs/by-name/no/noctalia-qs/package.nix
+++ b/pkgs/by-name/no/noctalia-qs/package.nix
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/noctalia-dev/noctalia-qs";
-    description = "Flexbile QtQuick based desktop shell toolkit";
+    description = "Flexible QtQuick based desktop shell toolkit";
     license = lib.licenses.lgpl3Only;
     platforms = lib.platforms.linux;
     mainProgram = "quickshell";
diff --git a/pkgs/by-name/no/noisetorch/package.nix b/pkgs/by-name/no/noisetorch/package.nix
index 99f134fa70c4..8eccce354f2c 100644
--- a/pkgs/by-name/no/noisetorch/package.nix
+++ b/pkgs/by-name/no/noisetorch/package.nix
@@ -41,7 +41,7 @@ buildGoModule (finalAttrs: {
   '';
 
   meta = {
-    description = "Virtual microphone device with noise supression for PulseAudio";
+    description = "Virtual microphone device with noise suppression for PulseAudio";
     homepage = "https://github.com/noisetorch/NoiseTorch";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/no/nomad-autoscaler/package.nix b/pkgs/by-name/no/nomad-autoscaler/package.nix
index 9819a051d5f4..c8a792d492e8 100644
--- a/pkgs/by-name/no/nomad-autoscaler/package.nix
+++ b/pkgs/by-name/no/nomad-autoscaler/package.nix
@@ -78,7 +78,7 @@ let
       runHook postInstall
     '';
 
-    # make toggle-able, so that overrided versions can disable this check if
+    # make toggle-able, so that overridden versions can disable this check if
     # they want newer versions of the plugins without having to modify
     # the output logic
     doInstallCheck = true;
diff --git a/pkgs/by-name/no/notion-app-enhanced/package.nix b/pkgs/by-name/no/notion-app-enhanced/package.nix
index f5f3f9ae041f..45b47395f85a 100644
--- a/pkgs/by-name/no/notion-app-enhanced/package.nix
+++ b/pkgs/by-name/no/notion-app-enhanced/package.nix
@@ -25,7 +25,7 @@ appimageTools.wrapType2 {
   '';
 
   meta = {
-    description = "Notion Desktop builds with Notion Enhancer for Windows, MacOS and Linux";
+    description = "Notion Desktop builds with Notion Enhancer for Windows, macOS and Linux";
     homepage = "https://github.com/notion-enhancer/desktop";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ sei40kr ];
diff --git a/pkgs/by-name/oa/oauth2-proxy/package.nix b/pkgs/by-name/oa/oauth2-proxy/package.nix
index 8542c14bf37c..3ca4a13be3ed 100644
--- a/pkgs/by-name/oa/oauth2-proxy/package.nix
+++ b/pkgs/by-name/oa/oauth2-proxy/package.nix
@@ -25,7 +25,7 @@ buildGoModule rec {
   doInstallCheck = true;
 
   meta = {
-    description = "Reverse proxy that provides authentication with Google, Github, or other providers";
+    description = "Reverse proxy that provides authentication with Google, GitHub, or other providers";
     homepage = "https://github.com/oauth2-proxy/oauth2-proxy/";
     license = lib.licenses.mit;
     mainProgram = "oauth2-proxy";
diff --git a/pkgs/by-name/oc/octofetch/package.nix b/pkgs/by-name/oc/octofetch/package.nix
index c1b8bfd09d75..4dcb6ed16280 100644
--- a/pkgs/by-name/oc/octofetch/package.nix
+++ b/pkgs/by-name/oc/octofetch/package.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/azur1s/octofetch";
-    description = "Github user information on terminal";
+    description = "GitHub user information on terminal";
     license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "octofetch";
diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index ea99883f164d..bd52b6873645 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -498,7 +498,7 @@ in
     };
 
     meta = {
-      description = "Simple plugin that add an emergency stop buton on NavBar of OctoPrint";
+      description = "Simple plugin that add an emergency stop button on NavBar of OctoPrint";
       homepage = "https://github.com/Sebclem/OctoPrint-SimpleEmergencyStop";
       license = lib.licenses.agpl3Only;
       maintainers = with lib.maintainers; [ WhittlesJr ];
diff --git a/pkgs/by-name/oc/octosuite/package.nix b/pkgs/by-name/oc/octosuite/package.nix
index 9c66d69ff3a1..7b6ac8856f81 100644
--- a/pkgs/by-name/oc/octosuite/package.nix
+++ b/pkgs/by-name/oc/octosuite/package.nix
@@ -41,7 +41,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   doCheck = false;
 
   meta = {
-    description = "Advanced Github OSINT framework";
+    description = "Advanced GitHub OSINT framework";
     mainProgram = "octosuite";
     homepage = "https://github.com/bellingcat/octosuite";
     changelog = "https://github.com/bellingcat/octosuite/releases/tag/${finalAttrs.version}";
diff --git a/pkgs/by-name/on/onnx/package.nix b/pkgs/by-name/on/onnx/package.nix
index fcab2143a192..387e4410eeb3 100644
--- a/pkgs/by-name/on/onnx/package.nix
+++ b/pkgs/by-name/on/onnx/package.nix
@@ -87,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     export MAX_JOBS=$NIX_BUILD_CORES
   '';
 
-  # Leave the CMake bulid directory, export the `cmakeFlags` environment variable as CMAKE_ARGS so setup.py will pick
+  # Leave the CMake build directory, export the `cmakeFlags` environment variable as CMAKE_ARGS so setup.py will pick
   # them up, do the python build from the top-level, then resume the C++ build.
   preBuild = ''
     pushd ..
diff --git a/pkgs/by-name/op/openra/updater.sh b/pkgs/by-name/op/openra/updater.sh
index d8b06d17c2e2..30ad2c3b1596 100644
--- a/pkgs/by-name/op/openra/updater.sh
+++ b/pkgs/by-name/op/openra/updater.sh
@@ -18,7 +18,7 @@ if [[ ! -f "$depsFilePath" ]]; then
 fi
 
 # if on bleed, update to the latest commit from the bleed branch
-# otherwise, check Github releases for releases with a matching prefix
+# otherwise, check GitHub releases for releases with a matching prefix
 declare newVersion
 declare newHash
 if [[ "$build" == "bleed" ]]; then
diff --git a/pkgs/by-name/os/osmo-hlr/package.nix b/pkgs/by-name/os/osmo-hlr/package.nix
index 27e8fe9cceb6..0f523618be20 100644
--- a/pkgs/by-name/os/osmo-hlr/package.nix
+++ b/pkgs/by-name/os/osmo-hlr/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   meta = {
-    description = "Osmocom implementation of 3GPP Home Location Registr (HLR)";
+    description = "Osmocom implementation of 3GPP Home Location Register (HLR)";
     homepage = "https://osmocom.org/projects/osmo-hlr";
     license = lib.licenses.agpl3Plus;
     maintainers = [ lib.maintainers.markuskowa ];
diff --git a/pkgs/by-name/os/osmo-msc/package.nix b/pkgs/by-name/os/osmo-msc/package.nix
index 9e5e14d7bf87..84c270501c20 100644
--- a/pkgs/by-name/os/osmo-msc/package.nix
+++ b/pkgs/by-name/os/osmo-msc/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   meta = {
-    description = "Osmocom implementation of 3GPP Mobile Swtiching Centre (MSC)";
+    description = "Osmocom implementation of 3GPP Mobile Switching Centre (MSC)";
     mainProgram = "osmo-msc";
     homepage = "https://osmocom.org/projects/osmomsc/wiki";
     license = lib.licenses.agpl3Only;
diff --git a/pkgs/by-name/ot/otel-desktop-viewer/package.nix b/pkgs/by-name/ot/otel-desktop-viewer/package.nix
index 50a095b9c449..bc4be8a8fc8a 100644
--- a/pkgs/by-name/ot/otel-desktop-viewer/package.nix
+++ b/pkgs/by-name/ot/otel-desktop-viewer/package.nix
@@ -45,7 +45,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     changelog = "https://github.com/CtrlSpice/otel-desktop-viewer/releases/tag/v${finalAttrs.version}";
-    description = "Receive & visualize OpenTelemtry traces locally within one CLI tool";
+    description = "Receive & visualize OpenTelemetry traces locally within one CLI tool";
     homepage = "https://github.com/CtrlSpice/otel-desktop-viewer";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/pa/pandoc/package.nix b/pkgs/by-name/pa/pandoc/package.nix
index 72faf5ec68f0..4ba727d6b0e0 100644
--- a/pkgs/by-name/pa/pandoc/package.nix
+++ b/pkgs/by-name/pa/pandoc/package.nix
@@ -5,7 +5,7 @@
   haskell,
   removeReferencesTo,
   installShellFiles,
-  selectPandocCLI ? (p: p.pandoc-cli), # The version of pandoc-cli choosen from haskellPackages.
+  selectPandocCLI ? (p: p.pandoc-cli), # The version of pandoc-cli chosen from haskellPackages.
 }:
 
 let
diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
index 59fe84d69daf..2ddf27ff281e 100644
--- a/pkgs/by-name/pd/pdfding/package.nix
+++ b/pkgs/by-name/pd/pdfding/package.nix
@@ -52,7 +52,7 @@ python.pkgs.buildPythonPackage (finalAttrs: {
       ruamel-yaml
       whitenoise
 
-      # dependecies required for django collectstatic
+      # dependencies required for django collectstatic
       cryptography
       pyjwt
       requests
diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
index 9988fc6b9a11..fb2bd0ebac46 100644
--- a/pkgs/by-name/pe/perfect_dark/package.nix
+++ b/pkgs/by-name/pe/perfect_dark/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch =
-    # The project uses Git to retrieve version informations but our
+    # The project uses Git to retrieve version information but our
     # fetcher deletes the .git directory, so we replace the commands
     # with the correct data directly.
     ''
diff --git a/pkgs/by-name/ph/phd2/package.nix b/pkgs/by-name/ph/phd2/package.nix
index 0d0c3aa74fa4..f4fd4b448a5a 100644
--- a/pkgs/by-name/ph/phd2/package.nix
+++ b/pkgs/by-name/ph/phd2/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   # fixes build error because of missing include
-  # is in masster, should be removed with next release
+  # is in master, should be removed with next release
   patches = [
     (fetchpatch2 {
       url = "https://github.com/OpenPHDGuiding/phd2/commit/0927de6c8943fae7161457008b989bf72a05c638.patch?full_index=1";
diff --git a/pkgs/by-name/ph/photofield/package.nix b/pkgs/by-name/ph/photofield/package.nix
index 65d7c7f3c6c8..7bd7483d4e83 100644
--- a/pkgs/by-name/ph/photofield/package.nix
+++ b/pkgs/by-name/ph/photofield/package.nix
@@ -55,7 +55,7 @@ buildGoModule {
 
   tags = [ "embedui" ];
 
-  doCheck = false; # tries to modify filesytem
+  doCheck = false; # tries to modify filesystem
 
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index cac8e2bd6906..ddcb9c1ec4a9 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -16,7 +16,7 @@
 }:
 
 let
-  # A few more tests fail with python314Pacakges, indicating the code isn't
+  # A few more tests fail with python314Packages, indicating the code isn't
   # ready for it yet.
   pythonPackages = python313Packages;
   pyqt5 = if enablePlayback then pythonPackages.pyqt5-multimedia else pythonPackages.pyqt5;
diff --git a/pkgs/by-name/pi/pies/package.nix b/pkgs/by-name/pi/pies/package.nix
index e5499a017637..ad51f340a3e6 100644
--- a/pkgs/by-name/pi/pies/package.nix
+++ b/pkgs/by-name/pi/pies/package.nix
@@ -48,8 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
       notifications to the system administrator, invoking another external
       program, etc.
 
-      Pies can be used for a wide variety of tasks.  Its most obious use
-      is to put in backgound a program which normally cannot detach itself
+      Pies can be used for a wide variety of tasks.  Its most obvious use
+      is to put in background a program which normally cannot detach itself
       from the controlling terminal, such as, e.g., minicom.  It can
       launch and control components of some complex system, such as
       Jabberd or MeTA1 (and it offers much more control over them than the
diff --git a/pkgs/by-name/pl/plex-desktop/update.sh b/pkgs/by-name/pl/plex-desktop/update.sh
index 91c2bd15b7f6..433c8d062657 100755
--- a/pkgs/by-name/pl/plex-desktop/update.sh
+++ b/pkgs/by-name/pl/plex-desktop/update.sh
@@ -3,7 +3,7 @@
 
 
 # executing this script without arguments will
-# - find the newest stable plex-desktop version avaiable on snapcraft (https://snapcraft.io/plex-desktop)
+# - find the newest stable plex-desktop version available on snapcraft (https://snapcraft.io/plex-desktop)
 # - read the current plex-desktop version from the current nix expression
 # - update the nix expression if the versions differ
 # - try to build the updated version, exit if that fails
@@ -20,7 +20,7 @@ plex_nix="$nixpkgs/pkgs/by-name/pl/plex-desktop/package.nix"
 
 
 #
-# find the newest stable plex-desktop version avaiable on snapcraft
+# find the newest stable plex-desktop version available on snapcraft
 #
 
 # create bash array from snap info
diff --git a/pkgs/by-name/pl/plex-htpc/update.sh b/pkgs/by-name/pl/plex-htpc/update.sh
index 687e7e3fd715..433b21a8af05 100755
--- a/pkgs/by-name/pl/plex-htpc/update.sh
+++ b/pkgs/by-name/pl/plex-htpc/update.sh
@@ -3,7 +3,7 @@
 
 
 # executing this script without arguments will
-# - find the newest stable plex-htpc version avaiable on snapcraft (https://snapcraft.io/plex-htpc)
+# - find the newest stable plex-htpc version available on snapcraft (https://snapcraft.io/plex-htpc)
 # - read the current plex-htpc version from the current nix expression
 # - update the nix expression if the versions differ
 # - try to build the updated version, exit if that fails
@@ -20,7 +20,7 @@ plex_nix="$nixpkgs/pkgs/by-name/pl/plex-htpc/package.nix"
 
 
 #
-# find the newest stable plex-htpc version avaiable on snapcraft
+# find the newest stable plex-htpc version available on snapcraft
 #
 
 # create bash array from snap info
diff --git a/pkgs/by-name/pl/plexamp/update-plexamp.sh b/pkgs/by-name/pl/plexamp/update-plexamp.sh
index e241d92b5d87..ddd7abee3ca3 100755
--- a/pkgs/by-name/pl/plexamp/update-plexamp.sh
+++ b/pkgs/by-name/pl/plexamp/update-plexamp.sh
@@ -41,7 +41,7 @@ if diff "$DEFAULT_NIX" "$WORKING_NIX"; then
   exit 0
 fi
 
-# update sha hash (convenietly provided)
+# update sha hash (conveniently provided)
 sed -i "s@hash.* = .*;@hash = \"sha512-$SHA512\";@g" "$WORKING_NIX"
 
 # update the changelog ("just" increment the number)
diff --git a/pkgs/by-name/pl/plikd/package.nix b/pkgs/by-name/pl/plikd/package.nix
index 0e34e021a73d..4dc2d6459c03 100644
--- a/pkgs/by-name/pl/plikd/package.nix
+++ b/pkgs/by-name/pl/plikd/package.nix
@@ -18,7 +18,7 @@ buildGoModule (finalAttrs: {
     hash = "sha256-WCtfkzlZnyzZDwNDBrW06bUbLYTL2C704Y7aXbiVi5c=";
   };
 
-  # TODO build webapp from source (how to hanndle npm and bower deps?)
+  # TODO build webapp from source (how to handle npm and bower deps?)
   src-webapp = fetchurl {
     url = "https://github.com/root-gg/plik/releases/download/${finalAttrs.version}/plik-${finalAttrs.version}-linux-amd64.tar.gz";
     hash = "sha256-taUFXZJeUHYjjhrVlLgKYPxNn6W5o8uoEVcu+f5flCA=";
diff --git a/pkgs/by-name/pm/pmacct/package.nix b/pkgs/by-name/pm/pmacct/package.nix
index e58d1558dd26..f4e89e4779b0 100644
--- a/pkgs/by-name/pm/pmacct/package.nix
+++ b/pkgs/by-name/pm/pmacct/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    # Fixes GCC15 compatability
+    # Fixes GCC15 compatibility
     # Can be removed with the next release
     # Custom version of https://github.com/pmacct/pmacct/commit/6466578967d3d39c46f7ec10b308bca36568697d.patch
     # without the copyright date changes.
diff --git a/pkgs/by-name/po/ponysay/package.nix b/pkgs/by-name/po/ponysay/package.nix
index 0fa1c09cc9fb..456a89d371d5 100644
--- a/pkgs/by-name/po/ponysay/package.nix
+++ b/pkgs/by-name/po/ponysay/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Cowsay reimplemention for ponies";
+    description = "Cowsay reimplementation for ponies";
     homepage = "https://github.com/erkin/ponysay";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ bodil ];
diff --git a/pkgs/by-name/po/portablemc/package.nix b/pkgs/by-name/po/portablemc/package.nix
index cd22a688b430..ecf46d3bb844 100644
--- a/pkgs/by-name/po/portablemc/package.nix
+++ b/pkgs/by-name/po/portablemc/package.nix
@@ -36,7 +36,7 @@
   jdk17,
   jdk8,
 
-  # can be overriden to reduce the closure size
+  # can be overridden to reduce the closure size
   jvms ? [
     jdk25
     jdk21
diff --git a/pkgs/by-name/po/pouf/package.nix b/pkgs/by-name/po/pouf/package.nix
index 22ad54f4a30d..01db0b1e851e 100644
--- a/pkgs/by-name/po/pouf/package.nix
+++ b/pkgs/by-name/po/pouf/package.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = "make PREFIX=$out copy-data";
 
   meta = {
-    description = "CLI program for produce fake datas";
+    description = "CLI program for produce fake data";
     homepage = "https://github.com/mothsart/pouf";
     changelog = "https://github.com/mothsart/pouf/releases/tag/${finalAttrs.version}";
     maintainers = with lib.maintainers; [ mothsart ];
diff --git a/pkgs/by-name/pr/prism-model-checker/package.nix b/pkgs/by-name/pr/prism-model-checker/package.nix
index 5ab420365150..9ab277bc11ce 100644
--- a/pkgs/by-name/pr/prism-model-checker/package.nix
+++ b/pkgs/by-name/pr/prism-model-checker/package.nix
@@ -92,7 +92,7 @@ stdenv'.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Probabalistic Symbolic Model Checker";
+    description = "Probabilistic Symbolic Model Checker";
 
     homepage = "https://www.prismmodelchecker.org";
     license = lib.licenses.gpl2Plus;
diff --git a/pkgs/by-name/pr/prometheus-chrony-exporter/package.nix b/pkgs/by-name/pr/prometheus-chrony-exporter/package.nix
index 50a441b39410..d31115f774a1 100644
--- a/pkgs/by-name/pr/prometheus-chrony-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-chrony-exporter/package.nix
@@ -22,7 +22,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  # do not use real BuildDate, but fixed imagenary (commit date) for binary reproducibility
+  # do not use real BuildDate, but fixed imaginary (commit date) for binary reproducibility
   preBuild = ''
     ldflags+=" -X github.com/prometheus/common/version.BuildDate=$(cat BUILD_COMMIT_DATE)"
   '';
diff --git a/pkgs/by-name/pr/prometheus-tibber-exporter/package.nix b/pkgs/by-name/pr/prometheus-tibber-exporter/package.nix
index 174abda37cd2..5ea742174153 100644
--- a/pkgs/by-name/pr/prometheus-tibber-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-tibber-exporter/package.nix
@@ -23,7 +23,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  # do not use real BuildDate, but fixed imagenary (commit date) for binary reproducibility
+  # do not use real BuildDate, but fixed imaginary (commit date) for binary reproducibility
   preBuild = ''
     ldflags+=" -X github.com/prometheus/common/version.BuildDate=$(cat BUILD_COMMIT_DATE)"
   '';
diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
index fa05c2bcd53c..c2c63ef04b18 100644
--- a/pkgs/by-name/pr/proton-ge-bin/package.nix
+++ b/pkgs/by-name/pr/proton-ge-bin/package.nix
@@ -47,7 +47,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   /*
     We use the created releases, and not the tags, for the update script as nix-update loads releases.atom
-    that contains both. Sometimes upstream pushes the tags but the Github releases don't get created due to
+    that contains both. Sometimes upstream pushes the tags but the GitHub releases don't get created due to
     CI errors. Last time this happened was on 8-33, where a tag was created but no releases were created.
     As of 2024-03-13, there have been no announcements indicating that the CI has been fixed, and thus
     we avoid nix-update-script and use our own update script instead.
diff --git a/pkgs/by-name/pr/prr/package.nix b/pkgs/by-name/pr/prr/package.nix
index 57c09cb8c8db..e55d685fefde 100644
--- a/pkgs/by-name/pr/prr/package.nix
+++ b/pkgs/by-name/pr/prr/package.nix
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   checkInputs = [ cacert ];
 
   meta = {
-    description = "Tool that brings mailing list style code reviews to Github PRs";
+    description = "Tool that brings mailing list style code reviews to GitHub PRs";
     homepage = "https://github.com/danobi/prr";
     license = lib.licenses.gpl2Only;
     mainProgram = "prr";
diff --git a/pkgs/by-name/pr/prst/package.nix b/pkgs/by-name/pr/prst/package.nix
index 261abf5b0d91..e9f2af023937 100644
--- a/pkgs/by-name/pr/prst/package.nix
+++ b/pkgs/by-name/pr/prst/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
       This utility is best used for systematic searches of large prime numbers, either by public distributed projects or by private individuals.
       It can handle numbers of many popular forms like Proth numbers, Thabit numbers, generalized Fermat numbers, factorials, primorials and arbitrary numbers.
       Mersenne numbers are better handled by GIMPS.
-      It is assumed that input candiates are previously sieved by a sieving utility best suited for the specific form of numbers.
+      It is assumed that input candidates are previously sieved by a sieving utility best suited for the specific form of numbers.
     '';
     homepage = "https://github.com/patnashev/prst";
     maintainers = with lib.maintainers; [ dstremur ];
diff --git a/pkgs/by-name/pr/prusa-slicer/package.nix b/pkgs/by-name/pr/prusa-slicer/package.nix
index 1936fdf88a8a..be48844582c6 100644
--- a/pkgs/by-name/pr/prusa-slicer/package.nix
+++ b/pkgs/by-name/pr/prusa-slicer/package.nix
@@ -209,7 +209,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     "-DSLIC3R_FHS=1"
     "-DSLIC3R_GTK=3"
     "-DCMAKE_CXX_FLAGS=-DBOOST_LOG_DYN_LINK"
-    # there is many different min versions set accross different
+    # there is many different min versions set across different
     # Find*.cmake files, substituting them all is not viable
     "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
   ];
diff --git a/pkgs/by-name/pu/pulumi-bin/update.sh b/pkgs/by-name/pu/pulumi-bin/update.sh
index 4da7ff0fc381..376fa63458e4 100755
--- a/pkgs/by-name/pu/pulumi-bin/update.sh
+++ b/pkgs/by-name/pu/pulumi-bin/update.sh
@@ -18,7 +18,7 @@ SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
 VERSION=$1
 
 # An array of plugin names. The respective repository inside Pulumi's
-# Github organization is called pulumi-$name by convention.
+# GitHub organization is called pulumi-$name by convention.
 
 declare -a pulumi_repos
 pulumi_repos=(
diff --git a/pkgs/by-name/qg/qgo/package.nix b/pkgs/by-name/qg/qgo/package.nix
index 6f3b6384f660..0d4548016979 100644
--- a/pkgs/by-name/qg/qgo/package.nix
+++ b/pkgs/by-name/qg/qgo/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation {
       IGS-compatible servers (including some special tweaks for WING and LGS,
       also NNGS was reported to work) and locally against gnugo (or other
       GTP-compliant engines). It also has rudimentary support for editing SGF
-      files and parital support for CyberORO/WBaduk, Tygem, Tom, and eWeiqi
+      files and partial support for CyberORO/WBaduk, Tygem, Tom, and eWeiqi
       (developers of these backends are currently inactive, everybody is welcome
       to take them over).
 
diff --git a/pkgs/by-name/qi/qidi-studio/package.nix b/pkgs/by-name/qi/qidi-studio/package.nix
index 742ec7d2fa8a..135bed11d9ec 100644
--- a/pkgs/by-name/qi/qidi-studio/package.nix
+++ b/pkgs/by-name/qi/qidi-studio/package.nix
@@ -41,7 +41,7 @@ appimageTools.wrapType2 {
     description = "Slicer for QIDI 3D Printers, based on Bambu Studio";
     longDescription = ''
       QIDI Studio is a professional 3D printer slicing software, which is perfectly compatible with all printers and 3D printing filaments of QIDI Technology.
-      Multi-platform support, simple inerface, easy to use, complate functions, easy to learn 3D printing.
+      Multi-platform support, simple interface, easy to use, complete functions, easy to learn 3D printing.
     '';
     homepage = "https://github.com/QIDITECH/QIDIStudio";
     license = lib.licenses.agpl3Plus;
diff --git a/pkgs/by-name/ql/qlementine-icons/package.nix b/pkgs/by-name/ql/qlementine-icons/package.nix
index a90ff3ce6b61..d1c7aa7a46c4 100644
--- a/pkgs/by-name/ql/qlementine-icons/package.nix
+++ b/pkgs/by-name/ql/qlementine-icons/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
       standard, and vastly expands it, in 16×16 pixels.
 
       The icons are in SVG format, so can be scaled to any size without
-      loosing any quality. However, they've been designed to be used in
+      losing any quality. However, they've been designed to be used in
       `16×16` pixels, to be pixel-perfect.
     '';
     homepage = "https://github.com/oclero/qlementine-icons";
diff --git a/pkgs/by-name/qu/quick-lint-js/package.nix b/pkgs/by-name/qu/quick-lint-js/package.nix
index 8dbf16b71b7e..18bfca68d5d5 100644
--- a/pkgs/by-name/qu/quick-lint-js/package.nix
+++ b/pkgs/by-name/qu/quick-lint-js/package.nix
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    description = "Find bugs in Javascript programs";
+    description = "Find bugs in JavaScript programs";
     mainProgram = "quick-lint-js";
     homepage = "https://quick-lint-js.com";
     downloadPage = "https://github.com/quick-lint/quick-lint-js";
diff --git a/pkgs/by-name/qu/quickjs/package.nix b/pkgs/by-name/qu/quickjs/package.nix
index 6bad55b66e82..e4ca123bd186 100644
--- a/pkgs/by-name/qu/quickjs/package.nix
+++ b/pkgs/by-name/qu/quickjs/package.nix
@@ -91,9 +91,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://bellard.org/quickjs/";
-    description = "Small and embeddable Javascript engine";
+    description = "Small and embeddable JavaScript engine";
     longDescription = ''
-      QuickJS is a small and embeddable Javascript engine. It supports the
+      QuickJS is a small and embeddable JavaScript engine. It supports the
       ES2023 specification including modules, asynchronous generators, proxies
       and BigInt.
 
@@ -109,11 +109,11 @@ stdenv.mkDerivation (finalAttrs: {
         generators and full Annex B support (legacy web compatibility).
       - Passes nearly 100% of the ECMAScript Test Suite tests when selecting
         the ES2023 features. A summary is available at Test262 Report.
-      - Can compile Javascript sources to executables with no external dependency.
+      - Can compile JavaScript sources to executables with no external dependency.
       - Garbage collection using reference counting (to reduce memory usage and
         have deterministic behavior) with cycle removal.
       - Command line interpreter with contextual colorization implemented in
-        Javascript.
+        JavaScript.
       - Small built-in standard library with C library wrappers.
 
     '';
diff --git a/pkgs/by-name/qu/quickshell/package.nix b/pkgs/by-name/qu/quickshell/package.nix
index 53be131726b2..fea0c6b08830 100644
--- a/pkgs/by-name/qu/quickshell/package.nix
+++ b/pkgs/by-name/qu/quickshell/package.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://quickshell.org";
-    description = "Flexbile QtQuick based desktop shell toolkit";
+    description = "Flexible QtQuick based desktop shell toolkit";
     license = lib.licenses.lgpl3Only;
     platforms = lib.platforms.linux;
     mainProgram = "quickshell";
diff --git a/pkgs/by-name/ra/rawtherapee/package.nix b/pkgs/by-name/ra/rawtherapee/package.nix
index 00508760d363..6c0ab412d0cd 100644
--- a/pkgs/by-name/ra/rawtherapee/package.nix
+++ b/pkgs/by-name/ra/rawtherapee/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "5.12";
 
   src = fetchurl {
-    # The developers ask not to use the tarball from Github releases, see
+    # The developers ask not to use the tarball from GitHub releases, see
     # https://www.rawtherapee.com/downloads/5.12/#news-relevant-to-package-maintainers
     url = "https://rawtherapee.com/shared/source/rawtherapee-${finalAttrs.version}.tar.xz";
     hash = "sha256-2abBBTfWSihbxGVnX+WaqpTOMiOCPfvs8K4slZkILVc=";
diff --git a/pkgs/by-name/rc/rcshist/package.nix b/pkgs/by-name/rc/rcshist/package.nix
index f22aaaf77187..098a9308178a 100644
--- a/pkgs/by-name/rc/rcshist/package.nix
+++ b/pkgs/by-name/rc/rcshist/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
   };
 
   meta = {
-    description = "Utitity to display complete revision history of a set of RCS files";
+    description = "Utility to display complete revision history of a set of RCS files";
     homepage = "https://invisible-island.net/rcshist/rcshist.html";
     license = lib.licenses.bsd2;
     maintainers = [ lib.maintainers.kaction ];
diff --git a/pkgs/by-name/re/readability-extractor/package.nix b/pkgs/by-name/re/readability-extractor/package.nix
index 94152e28e0a8..f50b53437924 100644
--- a/pkgs/by-name/re/readability-extractor/package.nix
+++ b/pkgs/by-name/re/readability-extractor/package.nix
@@ -21,7 +21,7 @@ buildNpmPackage rec {
 
   meta = {
     homepage = "https://github.com/ArchiveBox/readability-extractor";
-    description = "Javascript wrapper around Mozilla Readability for ArchiveBox to call as a oneshot CLI to extract article text";
+    description = "JavaScript wrapper around Mozilla Readability for ArchiveBox to call as a oneshot CLI to extract article text";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ viraptor ];
     mainProgram = "readability-extractor";
diff --git a/pkgs/by-name/re/reredirect/package.nix b/pkgs/by-name/re/reredirect/package.nix
index fa8d52b9c237..9cb204780971 100644
--- a/pkgs/by-name/re/reredirect/package.nix
+++ b/pkgs/by-name/re/reredirect/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Tool to dynamicly redirect outputs of a running process";
+    description = "Tool to dynamically redirect outputs of a running process";
     homepage = "https://github.com/jerome-pouiller/reredirect";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.tobim ];
diff --git a/pkgs/by-name/re/resnap/package.nix b/pkgs/by-name/re/resnap/package.nix
index 5b635a0a5878..87cb1de7bd99 100644
--- a/pkgs/by-name/re/resnap/package.nix
+++ b/pkgs/by-name/re/resnap/package.nix
@@ -45,7 +45,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Take screnshots of your reMarkable tablet over SSH";
+    description = "Take screenshots of your reMarkable tablet over SSH";
     homepage = "https://github.com/cloudsftp/reSnap";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ _404wolf ];
diff --git a/pkgs/by-name/ri/riemann-dash/package.nix b/pkgs/by-name/ri/riemann-dash/package.nix
index c6b260937bcf..9e12ed1e12ac 100644
--- a/pkgs/by-name/ri/riemann-dash/package.nix
+++ b/pkgs/by-name/ri/riemann-dash/package.nix
@@ -12,7 +12,7 @@ bundlerApp {
   passthru.updateScript = bundlerUpdateScript "riemann-dash";
 
   meta = {
-    description = "Javascript, websockets-powered dashboard for Riemann";
+    description = "JavaScript, websockets-powered dashboard for Riemann";
     homepage = "https://github.com/riemann/riemann-dash";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/rn/rnxcmp/test.nix b/pkgs/by-name/rn/rnxcmp/test.nix
index 2b492fe31cc2..ad1933f80940 100644
--- a/pkgs/by-name/rn/rnxcmp/test.nix
+++ b/pkgs/by-name/rn/rnxcmp/test.nix
@@ -1,7 +1,7 @@
-# Data flow for testing CRX2RNX and RNX2CRX (file type after each step in paranthesis):
+# Data flow for testing CRX2RNX and RNX2CRX (file type after each step in parenthesis):
 # Example file --(.crx.gz)--> unzip --(.crx)--> CRX2RNX --(.rnx)--> RNX2CRX --(.crx)--> compare two crx files
 
-# Data flow for testing CRZ2RNX and RNX2CRZ (file type after each step in paranthesis):
+# Data flow for testing CRZ2RNX and RNX2CRZ (file type after each step in parenthesis):
 # Example files --(.crx.gz)--> CRZ2RNX --(.rnx)--> RNX2CRZ --(.crx.gz)--> unzip --(.crx)--v
 #                         \--> unzip --(.crx)-------------------------------------------> compare crx files
 # The last unzip step is needed because the .crx files themselves contain
diff --git a/pkgs/by-name/ro/roslyn-ls/package.nix b/pkgs/by-name/ro/roslyn-ls/package.nix
index 9e51067b2b93..50e61fe797d3 100644
--- a/pkgs/by-name/ro/roslyn-ls/package.nix
+++ b/pkgs/by-name/ro/roslyn-ls/package.nix
@@ -73,7 +73,7 @@ buildDotnetModule (finalAttrs: {
   dotnetFlags = [
     "-p:TargetRid=${rid}"
     # we don't want to build the binary
-    # and useAppHost is not enough, need to explicilty set to false
+    # and useAppHost is not enough, need to explicitly set to false
     "-p:UseAppHost=false"
     # avoid platform-specific crossgen packages
     "-p:PublishReadyToRun=false"
diff --git a/pkgs/by-name/ru/rubiks/package.nix b/pkgs/by-name/ru/rubiks/package.nix
index 791ad3f494a4..bb4fb2823553 100644
--- a/pkgs/by-name/ru/rubiks/package.nix
+++ b/pkgs/by-name/ru/rubiks/package.nix
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     longDescription = ''
       There are several programs for working with Rubik's cubes, by three
       different people. Look inside the directories under /src to see
-      specific info and licensing. In summary the three contributers are:
+      specific info and licensing. In summary the three contributors are:
 
 
       Michael Reid (GPL) http://www.math.ucf.edu/~reid/Rubik/optimal_solver.html
diff --git a/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix b/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
index f767b271d601..11f49cc2dd5b 100644
--- a/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
+++ b/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
@@ -63,7 +63,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
-    # FIXME: Pass overrided `rust-analyzer` once `buildRustPackage` also implements #119942
+    # FIXME: Pass overridden `rust-analyzer` once `buildRustPackage` also implements #119942
     # FIXME: test script can't find rust std lib so hover doesn't return expected result
     # https://github.com/NixOS/nixpkgs/pull/354304
     # tests.neovim-lsp = callPackage ./test-neovim-lsp.nix { };
diff --git a/pkgs/by-name/s3/s3rs/package.nix b/pkgs/by-name/s3/s3rs/package.nix
index 04139d0692eb..afd9ed96100b 100644
--- a/pkgs/by-name/s3/s3rs/package.nix
+++ b/pkgs/by-name/s3/s3rs/package.nix
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [ openssl ];
 
   meta = {
-    description = "S3 cli client with multi configs with diffent provider";
+    description = "S3 cli client with multi configs with different provider";
     homepage = "https://github.com/yanganto/s3rs";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ yanganto ];
diff --git a/pkgs/by-name/sc/sc/package.nix b/pkgs/by-name/sc/sc/package.nix
index 4358fa4b2e25..2120105d38ae 100644
--- a/pkgs/by-name/sc/sc/package.nix
+++ b/pkgs/by-name/sc/sc/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     longDescription = ''
       This is a fork of the old sc-7.16 application with attention paid to
       reduced compiler warnings, bugfixes, and functionality improvements
-      (e.g. mouse suport, configurability via .scrc).
+      (e.g. mouse support, configurability via .scrc).
       See CHANGES-git or README.md for a full list of changes.
     '';
 
diff --git a/pkgs/by-name/sd/SDL2_gfx/package.nix b/pkgs/by-name/sd/SDL2_gfx/package.nix
index 814e10a603eb..ba1eebb4773f 100644
--- a/pkgs/by-name/sd/SDL2_gfx/package.nix
+++ b/pkgs/by-name/sd/SDL2_gfx/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       The current components of the SDL_gfx library are:
 
-      - Graphic Primitives (SDL_gfxPrimitves.h)
+      - Graphic Primitives (SDL_gfxPrimitives.h)
       - Rotozoomer (SDL_rotozoom.h)
       - Framerate control (SDL_framerate.h)
       - MMX image filters (SDL_imageFilter.h)
diff --git a/pkgs/by-name/sd/SDL_gfx/package.nix b/pkgs/by-name/sd/SDL_gfx/package.nix
index 85ff0a8d4fb3..1e9f3d0097c9 100644
--- a/pkgs/by-name/sd/SDL_gfx/package.nix
+++ b/pkgs/by-name/sd/SDL_gfx/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       The current components of the SDL_gfx library are:
 
-      - Graphic Primitives (SDL_gfxPrimitves.h)
+      - Graphic Primitives (SDL_gfxPrimitives.h)
       - Rotozoomer (SDL_rotozoom.h)
       - Framerate control (SDL_framerate.h)
       - MMX image filters (SDL_imageFilter.h)
diff --git a/pkgs/by-name/se/seashells/package.nix b/pkgs/by-name/se/seashells/package.nix
index 34bc89062070..5cdb8ead2361 100644
--- a/pkgs/by-name/se/seashells/package.nix
+++ b/pkgs/by-name/se/seashells/package.nix
@@ -24,7 +24,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     description = "Pipe command-line programs to seashells.io";
     mainProgram = "seashells";
     longDescription = ''
-      Official cient for seashells.io, which allows you to view
+      Official client for seashells.io, which allows you to view
       command-line output on the web, in real-time.
     '';
     license = lib.licenses.mit;
diff --git a/pkgs/by-name/se/servarr-ffmpeg/package.nix b/pkgs/by-name/se/servarr-ffmpeg/package.nix
index 023bfab478a0..bd64094bc982 100644
--- a/pkgs/by-name/se/servarr-ffmpeg/package.nix
+++ b/pkgs/by-name/se/servarr-ffmpeg/package.nix
@@ -90,7 +90,7 @@ in
 
       # https://github.com/Servarr/ffmpeg-build/blob/bc29af6f0bf84bf9253d4d462611b1dc31ee688e/common.sh#L15-L45
 
-      # Disable unused functionnalities
+      # Disable unused functionalities
       "--disable-encoders"
       "--disable-muxers"
       "--disable-protocols"
diff --git a/pkgs/by-name/si/sieve-connect/package.nix b/pkgs/by-name/si/sieve-connect/package.nix
index dde0d2719c53..6e9f76d02c45 100644
--- a/pkgs/by-name/si/sieve-connect/package.nix
+++ b/pkgs/by-name/si/sieve-connect/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Client for the MANAGESIEVE Protocol";
     longDescription = ''
       This is sieve-connect. A client for the ManageSieve protocol,
-      as specifed in RFC 5804. Historically, this was MANAGESIEVE as
+      as specified in RFC 5804. Historically, this was MANAGESIEVE as
       implemented by timsieved in Cyrus IMAP.
     '';
     homepage = "https://github.com/philpennock/sieve-connect";
diff --git a/pkgs/by-name/si/silverfort-client/package.nix b/pkgs/by-name/si/silverfort-client/package.nix
index dc1ab977ae36..2163ed3b4530 100644
--- a/pkgs/by-name/si/silverfort-client/package.nix
+++ b/pkgs/by-name/si/silverfort-client/package.nix
@@ -21,7 +21,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       Silverfort automatically. Please download ${name} manually and add it
       to the Nix store using `nix-prefetch-url file:///$PWD/${name}`.
       It is recommended to add this file to the garbage collector root
-      to prevent grabage collection.
+      to prevent garbage collection.
     '';
   };
 
diff --git a/pkgs/by-name/sn/snabb/package.nix b/pkgs/by-name/sn/snabb/package.nix
index 4287d431a54b..d42b8e1419e3 100644
--- a/pkgs/by-name/sn/snabb/package.nix
+++ b/pkgs/by-name/sn/snabb/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     longDescription = ''
       Snabb Switch is a LuaJIT-based toolkit for writing high-speed
       packet networking code (such as routing, switching, firewalling,
-      and so on). It includes both a scripting inteface for creating
+      and so on). It includes both a scripting interface for creating
       new applications and also some built-in applications that are
       ready to run.
       It is especially intended for ISPs and other network operators.
diff --git a/pkgs/by-name/sn/snowcat/package.nix b/pkgs/by-name/sn/snowcat/package.nix
index b5623079827f..45b6fb27ac43 100644
--- a/pkgs/by-name/sn/snowcat/package.nix
+++ b/pkgs/by-name/sn/snowcat/package.nix
@@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
       There are two main modes of operation for Snowcat. With no positional
       argument, Snowcat will assume it is running inside of a cluster enabled
       with Istio, and begin to enumerate the required data. Optionally, you can
-      point snowcat at a directory containing Kubernets YAML files.
+      point snowcat at a directory containing Kubernetes YAML files.
     '';
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ jk ];
diff --git a/pkgs/by-name/so/solarus-launcher/package.nix b/pkgs/by-name/so/solarus-launcher/package.nix
index 9c0ff6a64260..115dd82c0125 100644
--- a/pkgs/by-name/so/solarus-launcher/package.nix
+++ b/pkgs/by-name/so/solarus-launcher/package.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Launcher for the Zelda-like ARPG game engine, Solarus";
     longDescription = ''
       Solarus is a game engine for Zelda-like ARPG games written in lua.
-      Many full-fledged games have been writen for the engine.
+      Many full-fledged games have been written for the engine.
       Games can be created easily using the editor.
     '';
     homepage = "https://www.solarus-games.org";
diff --git a/pkgs/by-name/so/solarus-quest-editor/package.nix b/pkgs/by-name/so/solarus-quest-editor/package.nix
index 3100cf9aa6ea..2d9104670539 100644
--- a/pkgs/by-name/so/solarus-quest-editor/package.nix
+++ b/pkgs/by-name/so/solarus-quest-editor/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "solarus-editor";
     longDescription = ''
       Solarus is a game engine for Zelda-like ARPG games written in lua.
-      Many full-fledged games have been writen for the engine.
+      Many full-fledged games have been written for the engine.
       Games can be created easily using the editor.
     '';
     homepage = "https://www.solarus-games.org";
diff --git a/pkgs/by-name/so/solarus/package.nix b/pkgs/by-name/so/solarus/package.nix
index e5e3fa27af2f..d70b1fc2dc25 100644
--- a/pkgs/by-name/so/solarus/package.nix
+++ b/pkgs/by-name/so/solarus/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Zelda-like ARPG game engine";
     longDescription = ''
       Solarus is a game engine for Zelda-like ARPG games written in lua.
-      Many full-fledged games have been writen for the engine.
+      Many full-fledged games have been written for the engine.
     '';
     homepage = "https://www.solarus-games.org";
     mainProgram = "solarus-run";
diff --git a/pkgs/by-name/sp/speed-cloudflare-cli/package.nix b/pkgs/by-name/sp/speed-cloudflare-cli/package.nix
index bd8fedd91dc5..449afd7a93c2 100644
--- a/pkgs/by-name/sp/speed-cloudflare-cli/package.nix
+++ b/pkgs/by-name/sp/speed-cloudflare-cli/package.nix
@@ -18,7 +18,7 @@ buildNpmPackage {
       sha256 = "sha256-kJ//zXBW2IQ5V5dJfAm8iGxf9QILH0uloNYiwG3pTe4=";
     };
 
-    # Applies the follwing PR:
+    # Applies the following PR:
     # https://github.com/KNawm/speed-cloudflare-cli/pull/38
     patches = [
       # fix: handle non-array response from /locations and format
diff --git a/pkgs/by-name/sp/spideroak/package.nix b/pkgs/by-name/sp/spideroak/package.nix
index 0393d819c12e..21b58db85230 100644
--- a/pkgs/by-name/sp/spideroak/package.nix
+++ b/pkgs/by-name/sp/spideroak/package.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation {
 
   meta = {
     homepage = "https://spideroak.com";
-    description = "Secure online backup and sychronization";
+    description = "Secure online backup and synchronization";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/sp/spotify/update.sh b/pkgs/by-name/sp/spotify/update.sh
index a05690ceedc4..246cd90bf16c 100755
--- a/pkgs/by-name/sp/spotify/update.sh
+++ b/pkgs/by-name/sp/spotify/update.sh
@@ -4,7 +4,7 @@ set -euo pipefail
 
 
 # executing this script without arguments will
-# - find the newest stable spotify version avaiable on snapcraft (https://snapcraft.io/spotify)
+# - find the newest stable spotify version available on snapcraft (https://snapcraft.io/spotify)
 # - read the current spotify version from the current nix expression
 # - update the nix expression if the versions differ
 # - try to build the updated version, exit if that fails
diff --git a/pkgs/by-name/sq/sqlcipher/package.nix b/pkgs/by-name/sq/sqlcipher/package.nix
index 03d4e398c231..e6c45dfcddd0 100644
--- a/pkgs/by-name/sq/sqlcipher/package.nix
+++ b/pkgs/by-name/sq/sqlcipher/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     TCLLIBDIR = "${placeholder "out"}/lib/tcl${lib.versions.majorMinor tcl.version}";
   };
 
-  # Rename files from sqlite3 to sqlcipher to prevent file collisons
+  # Rename files from sqlite3 to sqlcipher to prevent file collisions
   postInstall = ''
     mv $out/bin/{sqlite3,sqlcipher}
     mkdir $out/include/sqlcipher
diff --git a/pkgs/by-name/sr/srt-live-server/package.nix b/pkgs/by-name/sr/srt-live-server/package.nix
index 60db24f04eab..57d3e1689ca3 100644
--- a/pkgs/by-name/sr/srt-live-server/package.nix
+++ b/pkgs/by-name/sr/srt-live-server/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    description = "Open-source low latency livestreaming server, based on Secure Reliable Tranport (SRT)";
+    description = "Open-source low latency livestreaming server, based on Secure Reliable Transport (SRT)";
     license = lib.licenses.mit;
     homepage = "https://github.com/Edward-Wu/srt-live-server";
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/st/stardust-xr-gravity/package.nix b/pkgs/by-name/st/stardust-xr-gravity/package.nix
index 622fdd716393..9b99e839ca6c 100644
--- a/pkgs/by-name/st/stardust-xr-gravity/package.nix
+++ b/pkgs/by-name/st/stardust-xr-gravity/package.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Utility to launch apps and stardust clients at an offet";
+    description = "Utility to launch apps and stardust clients at an offset";
     homepage = "https://stardustxr.org";
     license = lib.licenses.mit;
     mainProgram = "gravity";
diff --git a/pkgs/by-name/st/static-server/package.nix b/pkgs/by-name/st/static-server/package.nix
index 0b3f87f69e31..f0bcd23fa337 100644
--- a/pkgs/by-name/st/static-server/package.nix
+++ b/pkgs/by-name/st/static-server/package.nix
@@ -23,7 +23,7 @@ buildGoModule (finalAttrs: {
   vendorHash = "sha256-1p3dCLLo+MTPxf/Y3zjxTagUi+tq7nZSj4ZB/aakJGY=";
 
   patches = [
-    # patch out debug.ReadBuidlInfo since version information is not available with buildGoModule
+    # patch out debug.ReadBuildInfo since version information is not available with buildGoModule
     (replaceVars ./version.patch {
       inherit (finalAttrs) version;
     })
diff --git a/pkgs/by-name/st/stegsolve/package.nix b/pkgs/by-name/st/stegsolve/package.nix
index 0124cefd0dc6..f3951c718eb3 100644
--- a/pkgs/by-name/st/stegsolve/package.nix
+++ b/pkgs/by-name/st/stegsolve/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    description = "Steganographic image analyzer, solver and data extractor for challanges";
+    description = "Steganographic image analyzer, solver and data extractor for challenges";
     homepage = "https://www.wechall.net/forum/show/thread/527/Stegsolve_1.3/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/su/subjs/package.nix b/pkgs/by-name/su/subjs/package.nix
index a004e59dd59a..cbfdbbab3bbe 100644
--- a/pkgs/by-name/su/subjs/package.nix
+++ b/pkgs/by-name/su/subjs/package.nix
@@ -24,11 +24,11 @@ buildGoModule (finalAttrs: {
   ];
 
   meta = {
-    description = "Fetcher for Javascript files";
+    description = "Fetcher for JavaScript files";
     mainProgram = "subjs";
     longDescription = ''
-      subjs fetches Javascript files from a list of URLs or subdomains.
-      Analyzing Javascript files can help you find undocumented endpoints,
+      subjs fetches JavaScript files from a list of URLs or subdomains.
+      Analyzing JavaScript files can help you find undocumented endpoints,
       secrets and more.
     '';
     homepage = "https://github.com/lc/subjs";
diff --git a/pkgs/by-name/sw/swaylock-plugin/package.nix b/pkgs/by-name/sw/swaylock-plugin/package.nix
index 367ba39197f5..5dfa969f69f3 100644
--- a/pkgs/by-name/sw/swaylock-plugin/package.nix
+++ b/pkgs/by-name/sw/swaylock-plugin/package.nix
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Screen locker for Wayland, forked from swaylock";
     longDescription = ''
-      swaylock-pulgins is a fork of swaylock, a screen locking utility for Wayland compositors.
+      swaylock-plugin is a fork of swaylock, a screen locking utility for Wayland compositors.
       On top of the usual swaylock features, it allow you to use a
       subcommand to generate the lockscreen background.
 
diff --git a/pkgs/by-name/sw/swingsane/package.nix b/pkgs/by-name/sw/swingsane/package.nix
index eeb3143ef9c5..eeb2a0203a64 100644
--- a/pkgs/by-name/sw/swingsane/package.nix
+++ b/pkgs/by-name/sw/swingsane/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
       using both local and remote Scanner Access Now Easy (SANE) servers.
       The most powerful feature is its ability to query back-ends for scanner
       specific options which can be set by the user as a scanner profile.
-      It also has support for authentication, mutlicast DNS discovery,
+      It also has support for authentication, multicast DNS discovery,
       simultaneous scan jobs, image transformation jobs (deskew, binarize,
       crop, etc), PDF and PNG output.
     '';
diff --git a/pkgs/by-name/sy/sysfsutils/package.nix b/pkgs/by-name/sy/sysfsutils/package.nix
index c2cf265c8248..e37de911027f 100644
--- a/pkgs/by-name/sy/sysfsutils/package.nix
+++ b/pkgs/by-name/sy/sysfsutils/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://linux-diag.sourceforge.net/Sysfsutils.html";
     longDescription = ''
-      These are a set of utilites built upon sysfs, a new virtual
+      These are a set of utilities built upon sysfs, a new virtual
       filesystem in Linux kernel versions 2.5+ that exposes a system's
       device tree.
     '';
diff --git a/pkgs/by-name/te/technitium-dns-server-library/package.nix b/pkgs/by-name/te/technitium-dns-server-library/package.nix
index 4ca8153c47b0..68c5826b831e 100644
--- a/pkgs/by-name/te/technitium-dns-server-library/package.nix
+++ b/pkgs/by-name/te/technitium-dns-server-library/package.nix
@@ -29,7 +29,7 @@ buildDotnetModule (finalAttrs: {
 
   meta = {
     changelog = "https://github.com/TechnitiumSoftware/DnsServer/blob/master/CHANGELOG.md";
-    description = "Library for Authorative and Recursive DNS server for Privacy and Security";
+    description = "Library for Authoritative and Recursive DNS server for Privacy and Security";
     homepage = "https://github.com/TechnitiumSoftware/DnsServer";
     license = lib.licenses.gpl3Only;
     mainProgram = "technitium-dns-server-library";
diff --git a/pkgs/by-name/te/technitium-dns-server/package.nix b/pkgs/by-name/te/technitium-dns-server/package.nix
index 0f2600aff3ac..45752d60153b 100644
--- a/pkgs/by-name/te/technitium-dns-server/package.nix
+++ b/pkgs/by-name/te/technitium-dns-server/package.nix
@@ -49,7 +49,7 @@ buildDotnetModule (finalAttrs: {
 
   meta = {
     changelog = "https://github.com/TechnitiumSoftware/DnsServer/blob/master/CHANGELOG.md";
-    description = "Authorative and Recursive DNS server for Privacy and Security";
+    description = "Authoritative and Recursive DNS server for Privacy and Security";
     homepage = "https://github.com/TechnitiumSoftware/DnsServer";
     license = lib.licenses.gpl3Only;
     mainProgram = "technitium-dns-server";
diff --git a/pkgs/by-name/te/teensy-udev-rules/package.nix b/pkgs/by-name/te/teensy-udev-rules/package.nix
index 78a7d415246b..edb8b4235568 100644
--- a/pkgs/by-name/te/teensy-udev-rules/package.nix
+++ b/pkgs/by-name/te/teensy-udev-rules/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
     description = "udev rules for the Teensy microcontrollers";
     longDescription = ''
       udev rules that give non-root users permission to communicate with the
-      Teensy family of microcontrolers.
+      Teensy family of microcontrollers.
 
       ModemManager (part of NetworkManager) can interfere with USB Serial
       devices, which includes the Teensy.  See comments in the .rules file (or
diff --git a/pkgs/by-name/te/telegraf/package.nix b/pkgs/by-name/te/telegraf/package.nix
index ad9aad2305e5..737613de9e42 100644
--- a/pkgs/by-name/te/telegraf/package.nix
+++ b/pkgs/by-name/te/telegraf/package.nix
@@ -30,7 +30,7 @@ buildGoModule (finalAttrs: {
     "-X=github.com/influxdata/telegraf/internal.Commit=${finalAttrs.src.rev}"
     "-X=github.com/influxdata/telegraf/internal.Version=${finalAttrs.version}"
   ]
-  # Binary is too large for the default GOT PLT displacments on 32-bit ARM;
+  # Binary is too large for the default GOT PLT displacements on 32-bit ARM;
   # need to use larger encoding otherwise linking fails with:
   # BFD (GNU Binutils) 2.46 assertion fail /build/binutils-with-gold-2.46/bfd/elf32-arm.c:9783
   ++ lib.optionals stdenv.hostPlatform.isAarch32 [
diff --git a/pkgs/by-name/te/terminal-parrot/package.nix b/pkgs/by-name/te/terminal-parrot/package.nix
index 2ffb46b10135..474beec19cb7 100644
--- a/pkgs/by-name/te/terminal-parrot/package.nix
+++ b/pkgs/by-name/te/terminal-parrot/package.nix
@@ -20,7 +20,7 @@ buildGoModule (finalAttrs: {
   doCheck = false;
 
   meta = {
-    description = "Shows colorful, animated party parrot in your terminial";
+    description = "Shows colorful, animated party parrot in your terminal";
     homepage = "https://github.com/jmhobbs/terminal-parrot";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.heel ];
diff --git a/pkgs/by-name/ti/tidal/update.sh b/pkgs/by-name/ti/tidal/update.sh
index 7810ec9c5faa..09b2e993e445 100755
--- a/pkgs/by-name/ti/tidal/update.sh
+++ b/pkgs/by-name/ti/tidal/update.sh
@@ -3,7 +3,7 @@
 set -euo pipefail
 
 # executing this script without arguments will
-# - find the newest stable spotify version avaiable on snapcraft (https://snapcraft.io/spotify)
+# - find the newest stable spotify version available on snapcraft (https://snapcraft.io/spotify)
 # - read the current spotify version from the current nix expression
 # - update the nix expression if the versions differ
 # - try to build the updated version, exit if that fails
diff --git a/pkgs/by-name/ti/tinyemu/package.nix b/pkgs/by-name/ti/tinyemu/package.nix
index bfef099f21ea..cf83d9b8fbce 100644
--- a/pkgs/by-name/ti/tinyemu/package.nix
+++ b/pkgs/by-name/ti/tinyemu/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
       Main features:
 
       - RISC-V system emulator supporting the RV128IMAFDQC base ISA (user level
-        ISA version 2.2, priviledged architecture version 1.10) including:
+        ISA version 2.2, privileged architecture version 1.10) including:
         - 32/64/128 bit integer registers
         - 32/64/128 bit floating point instructions (using the SoftFP Library)
         - Compressed instructions
@@ -61,8 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
       - Graphical display with SDL
       - JSON configuration file
       - Remote HTTP block device and filesystem
-      - Small code, easy to modify, few external dependancies
-      - Javascript version running Linux and Windows 2000.
+      - Small code, easy to modify, few external dependencies
+      - JavaScript version running Linux and Windows 2000.
     '';
     license = with lib.licenses; [
       mit
diff --git a/pkgs/by-name/to/todoist-electron/package.nix b/pkgs/by-name/to/todoist-electron/package.nix
index f0fd3a508b8a..25c2993add87 100644
--- a/pkgs/by-name/to/todoist-electron/package.nix
+++ b/pkgs/by-name/to/todoist-electron/package.nix
@@ -34,7 +34,7 @@ appimageTools.wrapAppImage {
 
   extraPkgs = pkgs: [ pkgs.hidapi ];
 
-  # Add desktop convencience stuff
+  # Add desktop convenience stuff
   extraInstallCommands = ''
     install -D --mode 0644 ${appimageContents}/todoist.desktop -t $out/share/applications
     install -D --mode 0644 ${appimageContents}/todoist.png -t $out/share/icons/hicolor/512x512/apps
diff --git a/pkgs/by-name/tr/tr-patcher/package.nix b/pkgs/by-name/tr/tr-patcher/package.nix
index 8304dacfe9ab..4a93f33eef5d 100644
--- a/pkgs/by-name/tr/tr-patcher/package.nix
+++ b/pkgs/by-name/tr/tr-patcher/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-    description = "Allow to update dependancies of the Tamriel-Data mod for morrowind";
+    description = "Allow to update dependencies of the Tamriel-Data mod for morrowind";
     mainProgram = "tr-patcher";
     homepage = "https://gitlab.com/bmwinger/tr-patcher";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
diff --git a/pkgs/by-name/tr/trayer/package.nix b/pkgs/by-name/tr/trayer/package.nix
index 7110e480abb6..74ee6da93b97 100644
--- a/pkgs/by-name/tr/trayer/package.nix
+++ b/pkgs/by-name/tr/trayer/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   '';
 
   patches = [
-    # Adding missing arg in function decleration
+    # Adding missing arg in function declaration
     (fetchpatch {
       name = "fix_function_dec.patch";
       url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/x11-misc/trayer-srg/files/trayer-srg-1.1.8-fix-define.patch?id=94ae89d1b044c24138d5c8903df68e9654a5462f";
diff --git a/pkgs/by-name/ud/udiskie/package.nix b/pkgs/by-name/ud/udiskie/package.nix
index 053f5332b9ad..357422c54606 100644
--- a/pkgs/by-name/ud/udiskie/package.nix
+++ b/pkgs/by-name/ud/udiskie/package.nix
@@ -96,7 +96,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     changelog = "https://github.com/coldfix/udiskie/blob/${finalAttrs.src.tag}/CHANGES.rst";
     description = "Removable disk automounter for udisks";
     longDescription = ''
-      udiskie is a udisks2 front-end that allows to manage removeable media such
+      udiskie is a udisks2 front-end that allows to manage removable media such
       as CDs or flash drives from userspace.
 
       Its features include:
diff --git a/pkgs/by-name/ud/udunits/package.nix b/pkgs/by-name/ud/udunits/package.nix
index d87e75af72dc..c3287104f71a 100644
--- a/pkgs/by-name/ud/udunits/package.nix
+++ b/pkgs/by-name/ud/udunits/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation {
 
   meta = {
     homepage = "https://www.unidata.ucar.edu/software/udunits/";
-    description = "C-based package for the programatic handling of units of physical quantities";
+    description = "C-based package for the programmatic handling of units of physical quantities";
     longDescription = ''
       The UDUNITS package supports units of physical quantities. Its C library
       provides for arithmetic manipulation of units and for conversion of
diff --git a/pkgs/by-name/ug/ugarit/package.nix b/pkgs/by-name/ug/ugarit/package.nix
index 12504c80de8e..40f8278f5c64 100644
--- a/pkgs/by-name/ug/ugarit/package.nix
+++ b/pkgs/by-name/ug/ugarit/package.nix
@@ -40,7 +40,7 @@ chickenPackages_4.eggDerivation rec {
 
   meta = {
     homepage = "https://www.kitten-technologies.co.uk/project/ugarit/";
-    description = "Backup/archival system based around content-addressible storage";
+    description = "Backup/archival system based around content-addressable storage";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/ul/ultrastardx/package.nix b/pkgs/by-name/ul/ultrastardx/package.nix
index 41386a463d70..044b5dfce63c 100644
--- a/pkgs/by-name/ul/ultrastardx/package.nix
+++ b/pkgs/by-name/ul/ultrastardx/package.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
       export NIX_LDFLAGS="$NIX_LDFLAGS ${items}"
     '';
 
-  # dlopened libgcc requires the rpath not to be shrinked
+  # dlopened libgcc requires the rpath not to be shrunk
   dontPatchELF = true;
 
   meta = {
diff --git a/pkgs/by-name/vc/vcv-rack/package.nix b/pkgs/by-name/vc/vcv-rack/package.nix
index 3d0b35ea1b16..cdfd95a002b4 100644
--- a/pkgs/by-name/vc/vcv-rack/package.nix
+++ b/pkgs/by-name/vc/vcv-rack/package.nix
@@ -164,7 +164,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    # N.B.: Loading modules may fail due to symbols used by the moodules
+    # N.B.: Loading modules may fail due to symbols used by the modules
     # not being found, to address this issue the libraries providing the
     # symbols are re-exported when building on Darwin using -Wl,-reexport-l.
     ./rack-minimize-vendoring.patch
diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
index 454079c9b6a7..c159dcdc372f 100644
--- a/pkgs/by-name/ve/vector/package.nix
+++ b/pkgs/by-name/ve/vector/package.nix
@@ -120,7 +120,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=sources::journald::tests::parses_string_sequences"
     "--skip=sources::journald::tests::reads_journal"
 
-    # No multicast access avaiable in sandbox
+    # No multicast access available in sandbox
     "--skip=sources::socket::test::multicast_and_unicast_udp_message"
     "--skip=sources::socket::test::multicast_udp_message"
     "--skip=sources::socket::test::multiple_multicast_addresses_udp_message"
diff --git a/pkgs/by-name/vi/viewnior/package.nix b/pkgs/by-name/vi/viewnior/package.nix
index ab06f10d4cfb..b99445e9c3b4 100644
--- a/pkgs/by-name/vi/viewnior/package.nix
+++ b/pkgs/by-name/vi/viewnior/package.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Fast and simple image viewer";
     longDescription = ''
-      Viewnior is insipred by big projects like Eye of Gnome, because of it's
+      Viewnior is inspired by big projects like Eye of Gnome, because of it's
       usability and richness,and by GPicView, because of it's lightweight design and
       minimal interface. So here comes Viewnior - small and light, with no compromise
       with the quality of it's functions. The program is made with better integration
diff --git a/pkgs/by-name/vy/vym/package.nix b/pkgs/by-name/vy/vym/package.nix
index 0ef8ae7ac292..4d442e8d56be 100644
--- a/pkgs/by-name/vy/vym/package.nix
+++ b/pkgs/by-name/vy/vym/package.nix
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
       get an overview over complex contexts, to sort your ideas etc.
 
       Maps can be drawn by hand on paper or a flip chart and help to structure
-      your thoughs. While a tree like structure like shown on this page can be
+      your thoughts. While a tree like structure like shown on this page can be
       drawn by hand or any drawing software vym offers much more features to
       work with such maps.
     '';
diff --git a/pkgs/by-name/wa/wabt/package.nix b/pkgs/by-name/wa/wabt/package.nix
index 14e8ca664108..eb85ba6a35a0 100644
--- a/pkgs/by-name/wa/wabt/package.nix
+++ b/pkgs/by-name/wa/wabt/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
          binary format
        * wasm2wat: the inverse of wat2wasm, translate from the binary format
          back to the text format (also known as a .wat)
-       * wasm-objdump: print information about a wasm binary. Similiar to
+       * wasm-objdump: print information about a wasm binary. Similar to
          objdump.
        * wasm-interp: decode and run a WebAssembly binary file using a
          stack-based interpreter
diff --git a/pkgs/by-name/wa/warp-terminal/update.sh b/pkgs/by-name/wa/warp-terminal/update.sh
index 2ea6f06b9e18..cb047233f636 100755
--- a/pkgs/by-name/wa/warp-terminal/update.sh
+++ b/pkgs/by-name/wa/warp-terminal/update.sh
@@ -53,10 +53,10 @@ get_version() {
     echo "$1" | grep -oP -m 1 '(?<=/v)[\d.\w]+(?=/)'
 }
 
-# nix-prefect-url seems to be uncompressing the archive then taking the hash
+# nix-prefetch-url seems to be uncompressing the archive then taking the hash
 # so just get the hash from fetchurl
 sri_get() {
-    local ouput sri
+    local output sri
     output=$(nix-build  --expr \
         "with import $nixpkgs {};
          fetchurl {
diff --git a/pkgs/by-name/wa/wasm-component-ld/package.nix b/pkgs/by-name/wa/wasm-component-ld/package.nix
index 9f9f5f9c89fc..44f2358062a0 100644
--- a/pkgs/by-name/wa/wasm-component-ld/package.nix
+++ b/pkgs/by-name/wa/wasm-component-ld/package.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-u1rV51QwPG7ZCB6d/P9+seO8yumxUJ9iQ3N58zijbGc=";
 
   # Tests require a rustc that can target wasm32-wasip1, including std. This is awkward for
-  # Nixpkgs to provide at the same time as providing a rustc that's targetting the actual target.
+  # Nixpkgs to provide at the same time as providing a rustc that's targeting the actual target.
   # TODO: work around by patching the test suite to invoke pkgsBuildTarget.rustc rather than just looking in PATH for any old rustc
   doCheck = false;
 
diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 7d7514eedcf1..9785ff80051c 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -96,8 +96,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
       ${manage} compress
     '';
 
-  # Upstream pins all dependencies, so their version constraints are mostly meanningless,
-  # except for a few packages maintained by themselfes.
+  # Upstream pins all dependencies, so their version constraints are mostly meaningless,
+  # except for a few packages maintained by themselves.
   # https://github.com/WeblateOrg/weblate/issues/20003#issuecomment-4691837274
   pythonRelaxDeps =
     let
diff --git a/pkgs/by-name/wi/widevine-cdm/aarch64-linux.nix b/pkgs/by-name/wi/widevine-cdm/aarch64-linux.nix
index f8ce102acdda..80aa1ae08ff6 100644
--- a/pkgs/by-name/wi/widevine-cdm/aarch64-linux.nix
+++ b/pkgs/by-name/wi/widevine-cdm/aarch64-linux.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp squashfs-root/WidevineCdm/LICENSE LICENSE.txt
   '';
 
-  # Accoring to widevine-installer: "Hack because Chromium hardcodes a check for this right now..."
+  # According to widevine-installer: "Hack because Chromium hardcodes a check for this right now..."
   postInstall = ''
     install -vD manifest.json "$out/share/google/chrome/WidevineCdm/manifest.json"
     install -vD LICENSE.txt "$out/share/google/chrome/WidevineCdm/License.txt"
diff --git a/pkgs/by-name/wo/wordlists/package.nix b/pkgs/by-name/wo/wordlists/package.nix
index b4fa7702c572..a6ab16ff1bca 100644
--- a/pkgs/by-name/wo/wordlists/package.nix
+++ b/pkgs/by-name/wo/wordlists/package.nix
@@ -58,7 +58,7 @@ symlinkJoin {
       [rockyou](https://en.wikipedia.org/wiki/RockYou#Data_breach)
       wordlist. If you want to modify the available wordlists you can override
       the `lists` attribute`. In your nixos configuration this would look
-      similiar to this:
+      similar to this:
 
       ```nix
       environment.systemPackages = [
diff --git a/pkgs/by-name/wp/wpgtk/package.nix b/pkgs/by-name/wp/wpgtk/package.nix
index c222439ab46d..28370985c435 100644
--- a/pkgs/by-name/wp/wpgtk/package.nix
+++ b/pkgs/by-name/wp/wpgtk/package.nix
@@ -57,7 +57,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     longDescription = ''
       In short, wpgtk is a colorscheme/wallpaper manager with a template system attached which lets you create templates from any textfile and will replace keywords on it on the fly, allowing for great styling and theming possibilities.
 
-      wpgtk uses pywal16 as its colorscheme generator, but builds upon it with a UI and other features, such as the abilty to mix and edit the colorschemes generated and save them with their respective wallpapers, having light and dark themes, hackable and fast GTK theme made specifically for wpgtk and custom keywords and values to replace in templates.
+      wpgtk uses pywal16 as its colorscheme generator, but builds upon it with a UI and other features, such as the ability to mix and edit the colorschemes generated and save them with their respective wallpapers, having light and dark themes, hackable and fast GTK theme made specifically for wpgtk and custom keywords and values to replace in templates.
 
       INFO: To work properly, this tool needs "programs.dconf.enable = true" on nixos or dconf installed. A reboot may be required after installing dconf.
     '';
diff --git a/pkgs/by-name/wr/wraith/package.nix b/pkgs/by-name/wr/wraith/package.nix
index e8311a65c9d3..272feea652f5 100644
--- a/pkgs/by-name/wr/wraith/package.nix
+++ b/pkgs/by-name/wr/wraith/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
       configure it. See https://github.com/wraith/wraith/wiki/GettingStarted .
 
       The binary will not run when moved onto non-NixOS systems; use patchelf
-      to fix its runtime dependenices.
+      to fix its runtime dependencies.
     '';
     homepage = "https://wraith.botpack.net/";
     license = lib.licenses.gpl2Plus;
diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 6e47fa7230d9..14cf1f243c8f 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -175,7 +175,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "xen";
   version = "4.20.4";
 
-  # This attribute can be overriden to correct the file paths in
+  # This attribute can be overridden to correct the file paths in
   # `passthru` when building an unstable Xen.
   upstreamVersion = finalAttrs.version;
   # Useful for further identifying downstream Xen variants. (i.e. Qubes)
diff --git a/pkgs/by-name/xf/xfsdump/package.nix b/pkgs/by-name/xf/xfsdump/package.nix
index 8fc4c7ee7e32..2d7886e597a8 100644
--- a/pkgs/by-name/xf/xfsdump/package.nix
+++ b/pkgs/by-name/xf/xfsdump/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace "cp include/install-sh ." "cp -f include/install-sh ."
   '';
 
-  # Conifigure scripts don't check PATH, see xfstests derviation
+  # Configure scripts don't check PATH, see xfstests derivation
   preConfigure = ''
     export MAKE=$(type -P make)
     export MSGFMT=$(type -P msgfmt)
diff --git a/pkgs/by-name/xk/xkbutils/package.nix b/pkgs/by-name/xk/xkbutils/package.nix
index 4df9a4f93fcc..9af4c5b3cf61 100644
--- a/pkgs/by-name/xk/xkbutils/package.nix
+++ b/pkgs/by-name/xk/xkbutils/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Collection of small XKB utilities";
     longDescription = ''
-      xkbutils is a collection of small utilities using the X Keyboard extenison:
+      xkbutils is a collection of small utilities using the X Keyboard extension:
       - xkbbell: generate X Keyboard Extension bell events
       - xkbvleds: display X Keyboard Extension LED state in a window
       - xkbwatch: report state changes using the X Keyboard Extension
diff --git a/pkgs/by-name/xs/xsane/package.nix b/pkgs/by-name/xs/xsane/package.nix
index a34e6e3ad49e..1e99dea09c12 100644
--- a/pkgs/by-name/xs/xsane/package.nix
+++ b/pkgs/by-name/xs/xsane/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-oOg94nUsT9LLKnHocY0S5g02Y9a1UazzZAjpEI/s+yM=";
   };
 
-  # add all fedora patchs. fix gcc-14 build among other things
+  # add all fedora patches. fix gcc-14 build among other things
   # https://src.fedoraproject.org/rpms/xsane/tree/main
   patches =
     let
diff --git a/pkgs/by-name/xs/xscast/package.nix b/pkgs/by-name/xs/xscast/package.nix
index 7892be0c05d4..b1f717340efe 100644
--- a/pkgs/by-name/xs/xscast/package.nix
+++ b/pkgs/by-name/xs/xscast/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation {
   meta = {
     homepage = "https://github.com/tckmn/xscast";
     license = lib.licenses.mit;
-    description = "Screencasts of windows with list of keystrokes overlayed";
+    description = "Screencasts of windows with list of keystrokes overlaid";
     maintainers = [ ];
     mainProgram = "xscast";
   };
diff --git a/pkgs/by-name/xv/xvkbd/package.nix b/pkgs/by-name/xv/xvkbd/package.nix
index db7c7015e44e..8af0f9789c9e 100644
--- a/pkgs/by-name/xv/xvkbd/package.nix
+++ b/pkgs/by-name/xv/xvkbd/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Virtual keyboard for X window system";
     longDescription = ''
       xvkbd is a virtual (graphical) keyboard program for X Window System which provides
-      facility to enter characters onto other clients (softwares) by clicking on a
+      facility to enter characters onto other clients (software) by clicking on a
       keyboard displayed on the screen.
     '';
     homepage = "http://t-sato.in.coocan.jp/xvkbd";
diff --git a/pkgs/by-name/ye/yelp-tools/package.nix b/pkgs/by-name/ye/yelp-tools/package.nix
index 249598201920..887f5a0d05cc 100644
--- a/pkgs/by-name/ye/yelp-tools/package.nix
+++ b/pkgs/by-name/ye/yelp-tools/package.nix
@@ -43,7 +43,7 @@ python3.pkgs.buildPythonApplication rec {
     python3.pkgs.lxml
   ];
 
-  strictDeps = false; # TODO: Meson cannot find xmllint oherwise. Maybe add it to machine file?
+  strictDeps = false; # TODO: Meson cannot find xmllint otherwise. Maybe add it to machine file?
 
   doCheck = true;
 
diff --git a/pkgs/by-name/yp/ypbind-mt/package.nix b/pkgs/by-name/yp/ypbind-mt/package.nix
index c52bca61a30f..1ef8a0f2d24c 100644
--- a/pkgs/by-name/yp/ypbind-mt/package.nix
+++ b/pkgs/by-name/yp/ypbind-mt/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    description = "Multithreaded daemon maintaining the NIS binding informations";
+    description = "Multithreaded daemon maintaining the NIS binding information";
     homepage = "https://github.com/thkukuk/ypbind-mt";
     changelog = "https://github.com/thkukuk/ypbind-mt/blob/master/NEWS";
     license = lib.licenses.gpl2Plus;
diff --git a/pkgs/by-name/ze/zenmap/package.nix b/pkgs/by-name/ze/zenmap/package.nix
index cdd955ed9427..7139d3930576 100644
--- a/pkgs/by-name/ze/zenmap/package.nix
+++ b/pkgs/by-name/ze/zenmap/package.nix
@@ -72,7 +72,7 @@ python3Packages.buildPythonApplication {
   '';
 
   meta = nmap.meta // {
-    description = "Offical nmap Security Scanner GUI";
+    description = "Official nmap Security Scanner GUI";
     homepage = "https://nmap.org/zenmap/";
     maintainers = with lib.maintainers; [
       dvaerum
