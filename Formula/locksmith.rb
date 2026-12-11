# typed: false
# frozen_string_literal: true

class Locksmith < Formula
  desc "Secure keychain-backed secrets manager with biometric authentication"
  homepage "https://github.com/bonjoski/locksmith"
  version "3.6.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.2/locksmith-darwin-arm64"
      sha256 "fa6edf03b3fb66d5df9928af6d14fc9799341dbabc4fede2615517cb914c8151"

      resource "summon-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.2/summon-locksmith-darwin-arm64"
        sha256 "be4af374a51e38c6c804bbfbf84f94296341ab24477cc8fdc930c318607e2d6c"
      end

      resource "git-credential-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.2/git-credential-locksmith-darwin-arm64"
        sha256 "8cc476f0b90c9cc12d840d47281f99890d06387114b1e31e51c8db5a5f1792a5"
      end

      resource "cockpit-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.2/locksmith-cockpit-darwin-arm64"
        sha256 "d958b3d100dd0a402982ec8b75156caab8e3886dc210b827a98e5d9cb846df0d"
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
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.2/locksmith-darwin-amd64"
      sha256 "4babfddd3fed4b1005d0075be26f2439c92fbb288b50f3463fc1104eb615bcb5"

      resource "summon-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.2/summon-locksmith-darwin-amd64"
        sha256 "19aa6f108e41918421fc0a19b15630792916d7eac653dc9cf1eb46336a868aaa"
      end

      resource "git-credential-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.2/git-credential-locksmith-darwin-amd64"
        sha256 "785ccd50ec218c0064fb99f92e09e7646777180dd4a7f41651885ca2c62af86f"
      end

      resource "cockpit-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.2/locksmith-cockpit-darwin-amd64"
        sha256 "72758fe3f3cf9760ac07486ec751a8bcf7694ea3b0a04c256ffebf670af394c8"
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
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.2/locksmith-linux-arm64"
      sha256 "83983ff4a0c3bc6bd7024e0eaef8c0c3875f4545495929dcab926e2929bb14ab"

      resource "git-credential-linux-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.2/git-credential-locksmith-linux-arm64"
        sha256 "1f3c2b9607bfcdb07fe7a1f982ad1015e815224a5bd46786fc70c20c4c80a5ea"
      end

      def install
        bin.install "locksmith-linux-arm64" => "locksmith"
        bin.install_symlink "locksmith" => "docker-credential-locksmith"
        resource("git-credential-linux-arm64").stage do
          bin.install "git-credential-locksmith-linux-arm64" => "git-credential-locksmith"
        end
      end
    else
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.2/locksmith-linux-amd64"
      sha256 "89790440e6354a1350fd5e76e133db4b896b396da46e9963cb5f53a3eb5ea681"

      resource "git-credential-linux-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.2/git-credential-locksmith-linux-amd64"
        sha256 "95e284726c7be8fb69cda6087b2ee3c09a0532c6d09eb8c81322ad99617362fe"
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
