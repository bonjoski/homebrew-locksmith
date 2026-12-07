# typed: false
# frozen_string_literal: true

class Locksmith < Formula
  desc "Secure keychain-backed secrets manager with biometric authentication"
  homepage "https://github.com/bonjoski/locksmith"
  version "3.5.5"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bonjoski/locksmith/releases/download/v3.5.5/locksmith-darwin-arm64"
      sha256 "f06823a148d0f129c3a6d5ee0cea31e6bffee8f3ca8443c2139f672a1a79c65d"

      resource "summon-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.5/summon-locksmith-darwin-arm64"
        sha256 "8f30fa4913744b2be2a673f83322935d6716014b7d1f790d1daaf85cc1bd3a4d"
      end

      resource "git-credential-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.5/git-credential-locksmith-darwin-arm64"
        sha256 "6d87b3d43963340a136936cfe259fc301feefe11ba790ed05eb62897c1a14f43"
      end

      resource "cockpit-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.5/locksmith-cockpit-darwin-arm64"
        sha256 "58467bd6278fe4faf5a3bf1a2f6c00fac4574d96b2d2c163b83a0fe157a63f98"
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
      url "https://github.com/bonjoski/locksmith/releases/download/v3.5.5/locksmith-darwin-amd64"
      sha256 "6a707c1953baf1fed70c334347dae77d15dccac4c900422280c775405f9cc092"

      resource "summon-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.5/summon-locksmith-darwin-amd64"
        sha256 "488f32f72a9f4c8feb7441879423c4120d361b6e45c9c11c83903cd29322fc06"
      end

      resource "git-credential-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.5/git-credential-locksmith-darwin-amd64"
        sha256 "49a57b60c41f7ab3b5009f573baab874e914b09aa8b0b90720cedb1456500aab"
      end

      resource "cockpit-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.5/locksmith-cockpit-darwin-amd64"
        sha256 "df78160df3a920d48806f437f806b63a62234218275d8e22d4195b06214e73b8"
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
      url "https://github.com/bonjoski/locksmith/releases/download/v3.5.5/locksmith-linux-arm64"
      sha256 "5ae7ef4d5564cc0ca86b262ecddef34b80439f3e94b1ebd0db67cc3266b7f7a3"

      resource "git-credential-linux-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.5/git-credential-locksmith-linux-arm64"
        sha256 "7e7a55268945a2f862600119e31346318fdd22269f90220c564b2c62defa083d"
      end

      def install
        bin.install "locksmith-linux-arm64" => "locksmith"
        bin.install_symlink "locksmith" => "docker-credential-locksmith"
        resource("git-credential-linux-arm64").stage do
          bin.install "git-credential-locksmith-linux-arm64" => "git-credential-locksmith"
        end
      end
    else
      url "https://github.com/bonjoski/locksmith/releases/download/v3.5.5/locksmith-linux-amd64"
      sha256 "5e242878b10270a9b33713baa84a7ffb34a3a883af72da7e0a11c84ef6f1f799"

      resource "git-credential-linux-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.5/git-credential-locksmith-linux-amd64"
        sha256 "dba0a32eeee87db5063fe3917de502daa6864fe24a9d25c2c712cc8223cdd6fc"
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
