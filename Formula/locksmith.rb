# typed: false
# frozen_string_literal: true

class Locksmith < Formula
  desc "Secure keychain-backed secrets manager with biometric authentication"
  homepage "https://github.com/bonjoski/locksmith"
  version "3.5.4"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bonjoski/locksmith/releases/download/v3.5.4/locksmith-darwin-arm64"
      sha256 "59dca1a6d7440ec3aff96815f0ddbe0bce50bf19b181c38f21c33152ec9e7798"

      resource "summon-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.4/summon-locksmith-darwin-arm64"
        sha256 "018f10bb296c0cee47454c12bd76e6a1fd4f877878e13aacb44805f8a20b8295"
      end

      resource "git-credential-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.4/git-credential-locksmith-darwin-arm64"
        sha256 "b70a202d9d5ba6adbd47b3034fcba4aa19b257c65c7b91b32aa11ec7bb1eb137"
      end

      resource "cockpit-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.4/locksmith-cockpit-darwin-arm64"
        sha256 "5f61aa68ae6945aab077027dfef8e9a4aeab61091c50057c73ebf36bf7a34da7"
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
      url "https://github.com/bonjoski/locksmith/releases/download/v3.5.4/locksmith-darwin-amd64"
      sha256 "24b386952f6120dc374d3a6532bcaae68ef2bfc69366da138a7cab303cd0f7a3"

      resource "summon-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.4/summon-locksmith-darwin-amd64"
        sha256 "f21a22b025509f20fde2904c180ca538a2170bde322dff31be5081e7b3fec480"
      end

      resource "git-credential-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.4/git-credential-locksmith-darwin-amd64"
        sha256 "49c1b4ee7056f697b8d606c90d407d2b743c7409046821587974c3d8a69041d2"
      end

      resource "cockpit-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.4/locksmith-cockpit-darwin-amd64"
        sha256 "e1ecd3cb3f481101308bd28574c49e94f1eef290daeb266393861849182335ab"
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
      url "https://github.com/bonjoski/locksmith/releases/download/v3.5.4/locksmith-linux-arm64"
      sha256 "9efa6c8331ebb5915d37ca65c5da8893fd800a40456c571c830f2b133433305e"

      resource "git-credential-linux-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.4/git-credential-locksmith-linux-arm64"
        sha256 "642af636beaf98a12fe0ee3b3d30580f824a7b8ebb358d47739087cde8a2bbff"
      end

      def install
        bin.install "locksmith-linux-arm64" => "locksmith"
        bin.install_symlink "locksmith" => "docker-credential-locksmith"
        resource("git-credential-linux-arm64").stage do
          bin.install "git-credential-locksmith-linux-arm64" => "git-credential-locksmith"
        end
      end
    else
      url "https://github.com/bonjoski/locksmith/releases/download/v3.5.4/locksmith-linux-amd64"
      sha256 "606994e38f068d92040c4bbe1b7be68ab1c812ec96835a7f943ebb0b20271581"

      resource "git-credential-linux-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.5.4/git-credential-locksmith-linux-amd64"
        sha256 "a69ad2caa2b9041a9821a646d4ff8259a936789d3ced53f6039984e6e44cf8a2"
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
