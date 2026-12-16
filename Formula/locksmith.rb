# typed: false
# frozen_string_literal: true

class Locksmith < Formula
  desc "Secure keychain-backed secrets manager with biometric authentication"
  homepage "https://github.com/bonjoski/locksmith"
  version "3.6.6"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.6/locksmith-darwin-arm64"
      sha256 "d5871b32f525382d34e4272fed91b05aee5827c9f201465a319a662b4523c4df"

      resource "summon-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.6/summon-locksmith-darwin-arm64"
        sha256 "1c089c53d186c72982f4bf10dc3333482f61c3f7e77818fc96cd29f84146eff3"
      end

      resource "git-credential-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.6/git-credential-locksmith-darwin-arm64"
        sha256 "a92191fc30e14d27d83745d875efe9afb61efdad89255fafb07405401f76b2ac"
      end

      resource "cockpit-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.6/locksmith-cockpit-darwin-arm64"
        sha256 "dfa4dd4e1033332a7c3d501fa353bc7636e4957aa5bea6c0376361ffa8e37ed4"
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
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.6/locksmith-darwin-amd64"
      sha256 "4ce8554e6ee069f360e8832278242412661a21293a9857d7a0fc4a1707752b31"

      resource "summon-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.6/summon-locksmith-darwin-amd64"
        sha256 "d43a82412565b552eec77694d63be90cee05436def3e6e90d1303fa7c2872c37"
      end

      resource "git-credential-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.6/git-credential-locksmith-darwin-amd64"
        sha256 "4cbc5ca1efbe21bffd6750bf18d7c0049c18196af22d791b1e658d13c8b0e487"
      end

      resource "cockpit-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.6/locksmith-cockpit-darwin-amd64"
        sha256 "3e6f338c1b5f5e40aa83621cd0c51d81f767bc3e6829e8d838b6b81ec05f0e5e"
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
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.6/locksmith-linux-arm64"
      sha256 "f5eb91c6ccf458713e0ee520bed9f74d9b81304af57813ad153e9581efd8b7cc"

      resource "git-credential-linux-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.6/git-credential-locksmith-linux-arm64"
        sha256 "8fd728d3274a6cdc3c158f6d7a763ffa9463bdc5b68288812b8a604fe945fb6f"
      end

      def install
        bin.install "locksmith-linux-arm64" => "locksmith"
        bin.install_symlink "locksmith" => "docker-credential-locksmith"
        resource("git-credential-linux-arm64").stage do
          bin.install "git-credential-locksmith-linux-arm64" => "git-credential-locksmith"
        end
      end
    else
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.6/locksmith-linux-amd64"
      sha256 "bdeaed04ee3c9ec04746d9fe2a8e7379719c5a53569c9e39c8dc33a4dbf5f3c5"

      resource "git-credential-linux-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.6/git-credential-locksmith-linux-amd64"
        sha256 "cce1bff6e8091968eb88c8fe2c3a970e51bcc9730367630edda1eaa2fb037662"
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
