# typed: false
# frozen_string_literal: true

class Locksmith < Formula
  desc "Secure keychain-backed secrets manager with biometric authentication"
  homepage "https://github.com/bonjoski/locksmith"
  version "3.6.7"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.7/locksmith-darwin-arm64"
      sha256 "9bfbd0c5fa5572664fc1921b7116513308f54e76eafceb5b012ec66f5828808c"

      resource "summon-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.7/summon-locksmith-darwin-arm64"
        sha256 "49429f695fd3a92b4e5bb83a44d3a3cbea86a89ece89c30e4c1efe04df079a97"
      end

      resource "git-credential-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.7/git-credential-locksmith-darwin-arm64"
        sha256 "4a5bb912fe6ebbcf8717bc229207dfa427f87e244abd78692992009488cc544d"
      end

      resource "cockpit-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.7/locksmith-cockpit-darwin-arm64"
        sha256 "e79e8c96d6d9f069c45ceebd4a13fba842600f5a64e26e78d71350d15d0416a1"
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
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.7/locksmith-darwin-amd64"
      sha256 "43c05e61fc9ad95035ed7c843a2d7de8b957ce03ac7943ca6403b32ebee4c553"

      resource "summon-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.7/summon-locksmith-darwin-amd64"
        sha256 "abacb70e85dcb30f880585b040d26ac9f74664eabf1a58bfb93d2dc33e00ac42"
      end

      resource "git-credential-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.7/git-credential-locksmith-darwin-amd64"
        sha256 "7eeb0425963b463961804814f8b670590659f2d423684978c24959257c3b748e"
      end

      resource "cockpit-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.7/locksmith-cockpit-darwin-amd64"
        sha256 "7639b7af0e10b3c471fb6afa43937f8b6c35a832b27309d588c03a89beed350b"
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
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.7/locksmith-linux-arm64"
      sha256 "84b9384c607c7b017a5017d6e9aeac2a90fb1256326436053109f62fd107951d"

      resource "git-credential-linux-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.7/git-credential-locksmith-linux-arm64"
        sha256 "0bf6c78c291c103422b50ee7f461196e280f3bb368269b5e9b3ed2698bb50093"
      end

      def install
        bin.install "locksmith-linux-arm64" => "locksmith"
        bin.install_symlink "locksmith" => "docker-credential-locksmith"
        resource("git-credential-linux-arm64").stage do
          bin.install "git-credential-locksmith-linux-arm64" => "git-credential-locksmith"
        end
      end
    else
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.7/locksmith-linux-amd64"
      sha256 "da678a607be8785a74d0ef2f96a877d66ddfb8b24c7949bd045d366cbd594cf1"

      resource "git-credential-linux-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.7/git-credential-locksmith-linux-amd64"
        sha256 "4747b172080a4342c86fed17ae441d27f57266083e970f1947345b9f9ef479c5"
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
