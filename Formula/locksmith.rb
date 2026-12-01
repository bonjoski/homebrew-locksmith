# typed: false
# frozen_string_literal: true

class Locksmith < Formula
  desc "Secure keychain-backed secrets manager with biometric authentication"
  homepage "https://github.com/bonjoski/locksmith"
  version "3.5.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bonjoski/locksmith/releases/download/v3.5.2/locksmith-darwin-arm64"
      sha256 "7cf13d81baa37c953146162623c9ddfd72e7a52be202adab4af744c77dc49113"

      resource "summon-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.2/summon-locksmith-darwin-arm64"
        sha256 "10e6fbdc504829f17e37c63d4fa4aabf8fb4bf86986ec16973c20549f1306283"
      end

      resource "git-credential-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.2/git-credential-locksmith-darwin-arm64"
        sha256 "b3518b7c7ea3785c6098c37961f4b5eb3564697b13e43f5af6e96e3d16c1b1e9"
      end

      resource "cockpit-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.2/locksmith-cockpit-darwin-arm64"
        sha256 "b1ef1ad2a2f2ff5fc00c4aa89e6e573f683e0a6541f6e1335d6e6d1e09e8d98a"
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
      url "https://github.com/bonjoski/locksmith/releases/download/v3.5.2/locksmith-darwin-amd64"
      sha256 "ceb57f23cf4737d7f403eccc625836a9000a45b706b2724c19f09933b4a7dae5"

      resource "summon-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.2/summon-locksmith-darwin-amd64"
        sha256 "763ecc0f50fddc27e63e063d901dda92b44bfcf3103b59d75ae41c293141351d"
      end

      resource "git-credential-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.2/git-credential-locksmith-darwin-amd64"
        sha256 "e78458cace5d7fafb295106b44786622ab83ab5c4e155432138a6d79acceb642"
      end

      resource "cockpit-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.2/locksmith-cockpit-darwin-amd64"
        sha256 "baa18d524c5a96dd699a1ca70b0553483efcb81ecdfe076bf05e3943099fe632"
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
      url "https://github.com/bonjoski/locksmith/releases/download/v3.5.2/locksmith-linux-arm64"
      sha256 "25d32568fb59bbe1fc736a3b9d5e1e7cc91f82fbfd16c5bddc4436004f9dd5d4"

      resource "git-credential-linux-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.2/git-credential-locksmith-linux-arm64"
        sha256 "96728bfa27b6080b4843a43359e392002e25248484cd2f1d6e9e53ab0dd22ad2"
      end

      def install
        bin.install "locksmith-linux-arm64" => "locksmith"
        bin.install_symlink "locksmith" => "docker-credential-locksmith"
        resource("git-credential-linux-arm64").stage do
          bin.install "git-credential-locksmith-linux-arm64" => "git-credential-locksmith"
        end
      end
    else
      url "https://github.com/bonjoski/locksmith/releases/download/v3.5.2/locksmith-linux-amd64"
      sha256 "74d1d3f5117f8d96712aabe6ae1c57efd6285f9bed1d7866873a9382926a96fa"

      resource "git-credential-linux-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.2/git-credential-locksmith-linux-amd64"
        sha256 "82cfbed1bab2fc2208fe41b55643cc2b9c90a39e1d39fa5d038e72ceb256d17a"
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
