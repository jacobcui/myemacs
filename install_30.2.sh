# Install dependencies
sudo apt install build-essential libgtk-3-dev libgnutls28-dev libjpeg-dev libpng-dev libtiff-dev libgif-dev libxpm-dev libncurses-dev texinfo

# Download Emacs 30.2 source
wget https://ftp.gnu.org/gnu/emacs/emacs-30.2.tar.xz
tar -xf emacs-30.2.tar.xz
cd emacs-30.2

# Configure and compile
./configure --with-gtk3
make -j$(nproc)
sudo make install
