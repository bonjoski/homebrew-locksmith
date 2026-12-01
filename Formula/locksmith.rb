# typed: false
# frozen_string_literal: true

class Locksmith < Formula
  desc "Secure keychain-backed secrets manager with biometric authentication"
  homepage "https://github.com/bonjoski/locksmith"
  version "3.5.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bonjoski/locksmith/releases/download/v3.5.3/locksmith-darwin-arm64"
      sha256 "b9db472d11c3d1603eb8ec3f6220be7e4478a7afa7787c72a2da69ef3b26985c"

      resource "summon-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.3/summon-locksmith-darwin-arm64"
        sha256 "0db8705dfc0e065a722486eceb16d7f74df29bd5a24080c04e7c637d9257cb64"
      end

      resource "git-credential-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.3/git-credential-locksmith-darwin-arm64"
        sha256 "fccf6513f6fa47b8349a858d132a93e4e359a3ffd405922b78a178ccd9ab1530"
      end

      resource "cockpit-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.3/locksmith-cockpit-darwin-arm64"
        sha256 "763bfd7bf13bf2a9a29ee6b6eee7cb5a41713d580b901e9f7ec387fef23a2383"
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
      url "https://github.com/bonjoski/locksmith/releases/download/v3.5.3/locksmith-darwin-amd64"
      sha256 "5158f5d7e01e1097cf79c9eadf956e3aa6c99a6ccf00e368073e2441839981d9"

      resource "summon-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.3/summon-locksmith-darwin-amd64"
        sha256 "78e755d8817e8aa3c691038e61078859d51c1273aa7a26d904cfc29e38b2608e"
      end

      resource "git-credential-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.3/git-credential-locksmith-darwin-amd64"
        sha256 "7d718258db8f36a8fd45117083f19c254531be1080208533e5cebf6fecca61c1"
      end

      resource "cockpit-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.3/locksmith-cockpit-darwin-amd64"
        sha256 "fb9de183e200229975743603cfd779c57fc85a1a521e5327a64273f5c83b780a"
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
      url "https://github.com/bonjoski/locksmith/releases/download/v3.5.3/locksmith-linux-arm64"
      sha256 "253436898c2a335e8b8e8e984bf39df04c78414ad279f4cad83e74fa48a6ca17"

      resource "git-credential-linux-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.3/git-credential-locksmith-linux-arm64"
        sha256 "a96cd110df9416035ae7e48b4245abc0e4293c4f1e0c5f516852ee62af32748d"
      end

      def install
        bin.install "locksmith-linux-arm64" => "locksmith"
        bin.install_symlink "locksmith" => "docker-credential-locksmith"
        resource("git-credential-linux-arm64").stage do
          bin.install "git-credential-locksmith-linux-arm64" => "git-credential-locksmith"
        end
      end
    else
      url "https://github.com/bonjoski/locksmith/releases/download/v3.5.3/locksmith-linux-amd64"
      sha256 "7200292795131596d7a2a70bcff1f2f3cbba3b569507b3ee83d4824c3a5df35b"

      resource "git-credential-linux-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.3/git-credential-locksmith-linux-amd64"
        sha256 "176d64114fd28b6668dc92aa179c5764be35ee6f14a1178139ecdce0764dba75"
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
