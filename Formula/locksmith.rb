# typed: false
# frozen_string_literal: true

class Locksmith < Formula
  desc "Secure keychain-backed secrets manager with biometric authentication"
  homepage "https://github.com/bonjoski/locksmith"
  version "3.6.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.0/locksmith-darwin-arm64"
      sha256 "16c14e385150c544fb328837d97ae59e536038860032d43572565ebce06be606"

      resource "summon-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.0/summon-locksmith-darwin-arm64"
        sha256 "ee03cc8798fd2369051593cb8b58bf075f73a768fc980644568eae45ce66f49e"
      end

      resource "git-credential-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.0/git-credential-locksmith-darwin-arm64"
        sha256 "dfd3ac1ea44a60c9e57745533b90ca70cfcdc6f1b48fb8da8e71c053d25c1a96"
      end

      resource "cockpit-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.0/locksmith-cockpit-darwin-arm64"
        sha256 "8a3251ab5ca882f0342288c239c2ee4403b1c9f61d9a8be23215349a86495d37"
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
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.0/locksmith-darwin-amd64"
      sha256 "3da5208880da06300022b75b51058022eea79b4d4290c155e0b60320d439e690"

      resource "summon-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.0/summon-locksmith-darwin-amd64"
        sha256 "0831e64ec0bc16adead6d79d37bfb6d9779aa6be740eb4bc1117632eabc92ee3"
      end

      resource "git-credential-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.0/git-credential-locksmith-darwin-amd64"
        sha256 "cbc2701dfb67fc0fcd8075280f2ed506797721763d1e4f0951fb2bf24c0f477d"
      end

      resource "cockpit-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.0/locksmith-cockpit-darwin-amd64"
        sha256 "58dc9cd490ed7d6356d9faa1f7184bc26d35052670f60f82f4a639ebdbf5bcd4"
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
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.0/locksmith-linux-arm64"
      sha256 "912bea43771c6eb861418dd5d1cf678a25d79149b0b31bfce44643d2a667912d"

      resource "git-credential-linux-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.0/git-credential-locksmith-linux-arm64"
        sha256 "97e8f4b48aa8178d32d1e1bbe443ed0a2b93bb09e3ef3af8ffc59ea00bdfc282"
      end

      def install
        bin.install "locksmith-linux-arm64" => "locksmith"
        bin.install_symlink "locksmith" => "docker-credential-locksmith"
        resource("git-credential-linux-arm64").stage do
          bin.install "git-credential-locksmith-linux-arm64" => "git-credential-locksmith"
        end
      end
    else
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.0/locksmith-linux-amd64"
      sha256 "28b72734b354e620867266b7c520a034d1d1695ce7063ff3ddfb74a173c3ee01"

      resource "git-credential-linux-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.0/git-credential-locksmith-linux-amd64"
        sha256 "53c8f7786cb39cc0c293d3ca21e2c78c4a3f930d418cab9852bed8f2cd97210a"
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
