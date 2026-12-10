cd dists/stable/main/binary-iphoneos-arm
apt-ftparchive packages ../../../../pool/main/iphoneos-arm > Packages
gzip -9 -kf Packages
bzip2 -9 -kf Packages

cd ../binary-iphoneos-arm64
apt-ftparchive packages ../../../../pool/main/iphoneos-arm64 > Packages
gzip -9 -kf Packages
bzip2 -9 -kf Packages

cd ../../../..
apt-ftparchive packages pool > Packages
gzip -9 -kf Packages
bzip2 -9 -kf Packages

apt-ftparchive -c release.conf release . > Release
gpg -abs -o Release.gpg Release
gpg --clearsign -o InRelease Release