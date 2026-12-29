# typed: false
# frozen_string_literal: true

class Locksmith < Formula
  desc "Secure keychain-backed secrets manager with biometric authentication"
  homepage "https://github.com/bonjoski/locksmith"
  version "3.7.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bonjoski/locksmith/releases/download/v3.7.0/locksmith-darwin-arm64"
      sha256 "b50422177579c866104f0cd7a8b03413d0fceb39c8d81056b2f3d48dd46eab78"

      resource "summon-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.7.0/summon-locksmith-darwin-arm64"
        sha256 "a9827de69e44fbfd1c9ff733ade299a19c6e3094126d95a74c9c54c4536eb1bb"
      end

      resource "git-credential-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.7.0/git-credential-locksmith-darwin-arm64"
        sha256 "d79152833fa4cae178031b092f55d97517f5f165e8680c45eb8fba4ff2b27655"
      end

      resource "cockpit-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.7.0/locksmith-cockpit-darwin-arm64"
        sha256 "6c0828ad97f92c766a1045450a549edef6d5c2c6b161d096f132b08e2565cf8f"
      end

      def install
        bin.install "locksmith-darwin-arm64" => "locksmith"
        bin.install_symlink "locksmith" => "docker-credential-locksmith"
        resource("summon-arm64").stage do
          bin.install "summon-locksmith-darwin-arm64" => "summon-locksmith"
        end
        resource("git-credential-arm64").stage do
          bin.install "git-credential-locksmith-darwin-arm64" => "git-credential-locksmith"
        end
        resource("cockpit-arm64").stage do
          bin.install "locksmith-cockpit-darwin-arm64" => "locksmith-cockpit"
        end
      end
    else
      url "https://github.com/bonjoski/locksmith/releases/download/v3.7.0/locksmith-darwin-amd64"
      sha256 "b144198a8933c755102b4ac278c541cd401d2127032b27e412a75983999ffd65"

      resource "summon-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.7.0/summon-locksmith-darwin-amd64"
        sha256 "eda3319948d014cabba79ac1d2d6c2e4043b3d6c233453589f893e86a6381d4e"
      end

      resource "git-credential-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.7.0/git-credential-locksmith-darwin-amd64"
        sha256 "c734e988d942dcb3aeeeabb670e191a42dde56803df8e0b5c4ad0915f852e9d2"
      end

      resource "cockpit-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.7.0/locksmith-cockpit-darwin-amd64"
        sha256 "bee40db315dbd15c533ee4aaef7fcc4b5f973c36a40c376fa4814a194da3dc86"
      end

      def install
        bin.install "locksmith-darwin-amd64" => "locksmith"
        bin.install_symlink "locksmith" => "docker-credential-locksmith"
        resource("summon-amd64").stage do
          bin.install "summon-locksmith-darwin-amd64" => "summon-locksmith"
        end
        resource("git-credential-amd64").stage do
          bin.install "git-credential-locksmith-darwin-amd64" => "git-credential-locksmith"
        end
        resource("cockpit-amd64").stage do
          bin.install "locksmith-cockpit-darwin-amd64" => "locksmith-cockpit"
        end
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bonjoski/locksmith/releases/download/v3.7.0/locksmith-linux-arm64"
      sha256 "355955528577e9ac57c46bf1bb2ad80e500e997a9dae1f77ec4f92690c766c18"

      resource "git-credential-linux-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.7.0/git-credential-locksmith-linux-arm64"
        sha256 "963e71884548f31ef110555e0766337622ac0756bf06bf8a7ddd2cf13b49471c"
      end

      def install
        bin.install "locksmith-linux-arm64" => "locksmith"
        bin.install_symlink "locksmith" => "docker-credential-locksmith"
        resource("git-credential-linux-arm64").stage do
          bin.install "git-credential-locksmith-linux-arm64" => "git-credential-locksmith"
        end
      end
    else
      url "https://github.com/bonjoski/locksmith/releases/download/v3.7.0/locksmith-linux-amd64"
      sha256 "c045c48ad4fe4f7f46e9281f7dc9b527625281fb81b53c6d96297c1190c99224"

      resource "git-credential-linux-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.7.0/git-credential-locksmith-linux-amd64"
        sha256 "5c63b483ca41dbf1651556a562d220f38ba0adac396291b8c8a676ef087a6917"
      end

      def install
        bin.install "locksmith-linux-amd64" => "locksmith"
        bin.install_symlink "locksmith" => "docker-credential-locksmith"
        resource("git-credential-linux-amd64").stage do
          bin.install "git-credential-locksmith-linux-amd64" => "git-credential-locksmith"
        end
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/locksmith --version 2>&1")
    assert_predicate bin/"git-credential-locksmith", :exist?
    assert_predicate bin/"docker-credential-locksmith", :exist?
    assert_predicate bin/"locksmith-cockpit", :exist? if OS.mac?
  end
end
