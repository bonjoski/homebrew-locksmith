# typed: false
# frozen_string_literal: true

class Locksmith < Formula
  desc "Secure keychain-backed secrets manager with biometric authentication"
  homepage "https://github.com/bonjoski/locksmith"
  version "3.8.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bonjoski/locksmith/releases/download/v3.8.0/locksmith-darwin-arm64"
      sha256 "d9f666400848452ccfe685c69c0b3b795892d0a74167e1bf9afa4a42876c07ff"

      resource "summon-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.8.0/summon-locksmith-darwin-arm64"
        sha256 "3612b72c09d80fa61ce93f2ccdd6f822b24b6fd0c01ea8f7ee3618a86405b466"
      end

      resource "git-credential-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.8.0/git-credential-locksmith-darwin-arm64"
        sha256 "b8e07e4c29e9a6d902c9e2dad350e2f5d8c573ac68f3ae7628edd3994ae6e233"
      end

      resource "cockpit-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.8.0/locksmith-cockpit-darwin-arm64"
        sha256 "8e3797ac28601d872bd6a6ac679f00a63b2dce3f8289014656bd0fd39a9dbc00"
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
      url "https://github.com/bonjoski/locksmith/releases/download/v3.8.0/locksmith-darwin-amd64"
      sha256 "abd0cc3eb01ed9c8ea3d45e88db4fd58a96977cd067b974111742e483b7c2625"

      resource "summon-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.8.0/summon-locksmith-darwin-amd64"
        sha256 "f5c7dbaacf4f9783c93a438c7442cf0f6a7bedf117be84ba1d3f6f40acac146c"
      end

      resource "git-credential-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.8.0/git-credential-locksmith-darwin-amd64"
        sha256 "86aeca2cb66ee51a555670f50d9d931af9492f3f59efe04cc25eeb3363ccdf9d"
      end

      resource "cockpit-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.8.0/locksmith-cockpit-darwin-amd64"
        sha256 "61f9c450c8fad18596f1643fdff2261f3c1bc584c441e450a03ad2d5c6eeda76"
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
      url "https://github.com/bonjoski/locksmith/releases/download/v3.8.0/locksmith-linux-arm64"
      sha256 "4061b9195a4d416834e1893e264727fea77ae5a443abaca1b7bc322e756ccec6"

      resource "git-credential-linux-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.8.0/git-credential-locksmith-linux-arm64"
        sha256 "1189d05bf7bff6203ce4675ff3d7cec8b3735fba9c85cf5e7e0f6166834377a0"
      end

      def install
        bin.install "locksmith-linux-arm64" => "locksmith"
        bin.install_symlink "locksmith" => "docker-credential-locksmith"
        resource("git-credential-linux-arm64").stage do
          bin.install "git-credential-locksmith-linux-arm64" => "git-credential-locksmith"
        end
      end
    else
      url "https://github.com/bonjoski/locksmith/releases/download/v3.8.0/locksmith-linux-amd64"
      sha256 "3babdbba08e0e5022f0600efc3fdeef77e95a0a5dcb6b94b9e87cc8fc8607bfa"

      resource "git-credential-linux-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.8.0/git-credential-locksmith-linux-amd64"
        sha256 "5d50fb7aeff37a704c7dee1b568e97304b6d736d4d9639f7b741268232da11c8"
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
