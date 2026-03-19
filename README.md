# mirror-localhost
To bypass Felca's Law.

/srv/mirror/debs/
  ├── Packages.gz
  └── *.deb

  # Gera chave GPG
gpg --gen-key

# Assina o repositório
gpg --armor --export SEU_EMAIL > /srv/mirror/debs/public.key
apt-ftparchive release . > Release
gpg --clearsign -o InRelease Release

wget http://servidor/debs/public.key | apt-key add -
# Remove o [trusted=yes] do sources.list
