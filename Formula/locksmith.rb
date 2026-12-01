# typed: false
# frozen_string_literal: true

class Locksmith < Formula
  desc "Secure keychain-backed secrets manager with biometric authentication"
  homepage "https://github.com/bonjoski/locksmith"
  version "3.5.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bonjoski/locksmith/releases/download/v3.5.0/locksmith-darwin-arm64"
      sha256 "41e35f1a35b2b40824783efd62d0f954b4f4754f387d8498b50a13a2cfa6f8fb"

      resource "summon-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.0/summon-locksmith-darwin-arm64"
        sha256 "d281f92979b895b008ec84991d83d8ca327f8d3b9c64f5f1cce77991fadb53cb"
      end

      resource "git-credential-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.0/git-credential-locksmith-darwin-arm64"
        sha256 "4523af1caf7b14707b3246b8fba7ed565c14aa734530c17962913c6287d3cb49"
      end

      resource "cockpit-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.0/locksmith-cockpit-darwin-arm64"
        sha256 "966f5f110ce1ec662188b7cf3d79fc7756f472d818083bd2b590e195c5cd28a2"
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
      url "https://github.com/bonjoski/locksmith/releases/download/v3.5.0/locksmith-darwin-amd64"
      sha256 "ca2c86bb3d3e749da9d43411c0c6903b04c7dc11b9f6db215778383150eca477"

      resource "summon-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.0/summon-locksmith-darwin-amd64"
        sha256 "01aca095a211de90575e09381c002d633100e4713316ba3e1ed52b04115fbe42"
      end

      resource "git-credential-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.0/git-credential-locksmith-darwin-amd64"
        sha256 "a7bac1ce301b6cc783dc89568500c806530d5f0ec078c2ae88694c6d384e653d"
      end

      resource "cockpit-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.0/locksmith-cockpit-darwin-amd64"
        sha256 "12982bf841e75fe1afd0ff520aae770bc46471341ab3db71b11849286f504666"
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
      url "https://github.com/bonjoski/locksmith/releases/download/v3.5.0/locksmith-linux-arm64"
      sha256 "5ba4863a4318a94728ee837c05e0305960a82f29c9aee37f98522248245ff9a9"

      resource "git-credential-linux-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.0/git-credential-locksmith-linux-arm64"
        sha256 "d50bf6bcb11a70737a90ed778a7d6ac940cba9c532e55ed0817e53064f20c7c7"
      end

      def install
        bin.install "locksmith-linux-arm64" => "locksmith"
        bin.install_symlink "locksmith" => "docker-credential-locksmith"
        resource("git-credential-linux-arm64").stage do
          bin.install "git-credential-locksmith-linux-arm64" => "git-credential-locksmith"
        end
      end
    else
      url "https://github.com/bonjoski/locksmith/releases/download/v3.5.0/locksmith-linux-amd64"
      sha256 "494f224d42a795887b3733af723387546dd33e5f878023b551feba7739a55913"

      resource "git-credential-linux-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.0/git-credential-locksmith-linux-amd64"
        sha256 "4ec53df1ed69457ff218df3862ea282d28b19f35d7cbce74b360b9e25b9a464a"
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
