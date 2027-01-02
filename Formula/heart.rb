# Heart, Hottub's language for music and small WebAssembly programs: https://heart.hottub.tech
#
# It installs the ready-made command from Heart's release and, beside it, the Blood compiler that
# this Heart was tried with, from Blood's own release. Both are checked by their SHA-256.
class Heart < Formula
  desc "Language for music and small WebAssembly programs, built on Blood"
  homepage "https://heart.hottub.tech"
  version "0.1.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/joinhottub/heartlang/releases/download/heart-v0.1.3/heart-Darwin-arm64.tar.gz", using: :nounzip
      sha256 "788349a3dd118a395b6d005faecf97b3b2aac724d5a591b37ef6a2e8e54247ce"

      resource "blood" do
        url "https://github.com/anomalyco/blood/releases/download/v0.0.30/blood-0.0.30-macos-arm64.tar.gz"
        sha256 "302e8fa1c7cdf15822870f8c4577eb7fd1f4796f06beedba6f545f2ac55007ed"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/joinhottub/heartlang/releases/download/heart-v0.1.3/heart-Linux-x86_64.tar.gz", using: :nounzip
      sha256 "e0b43f4bdce6f7d71115469d121e67cb75d6ad4b0bd339c7d0936c9a7682ec5c"

      resource "blood" do
        url "https://github.com/anomalyco/blood/releases/download/v0.0.30/blood-0.0.30-linux-x86_64.tar.gz"
        sha256 "634709a5df3dcea0b6922ad6d48c426cfe92987f1457c4a13e678ab4915cf1ab"
      end
    end
    on_arm do
      url "https://github.com/joinhottub/heartlang/releases/download/heart-v0.1.3/heart-Linux-aarch64.tar.gz", using: :nounzip
      sha256 "33245bb848919f7b0b085e0d980f45446866ada73761e904ea2879cc7e842dc8"

      resource "blood" do
        url "https://github.com/anomalyco/blood/releases/download/v0.0.30/blood-0.0.30-linux-arm64.tar.gz"
        sha256 "db755c912a1de54152ba1cb7bebcc0cf7266356416df4f29e650df3bae96a387"
      end
    end
  end

  def install
    # The archive holds one hidden folder, .heart, which Homebrew would take for an empty archive.
    system "tar", "-xzf", Dir["heart-*.tar.gz"].first
    libexec.install ".heart/bin/heart"
    prefix.install Dir[".heart/LICENSE-*.txt"], ".heart/NOTICE"
    (libexec/"blood").install resource("blood")
    (bin/"heart").write_env_script libexec/"heart", HEART_COMPILER_BIN: libexec/"blood/blood", HEART_KEEPER: "brew"
  end

  def caveats
    <<~TEXT
      Begin with:
        heart new hello
        cd hello
        heart test
        heart run

      heart run and heart build need a C compiler; heart doctor says whether you have one.

      On a desktop, heart setup gives .heart files their icon. Before you uninstall Heart,
      heart remove --yes takes it back.
    TEXT
  end

  test do
    system bin/"heart", "new", "hello"
    cd "hello" do
      assert_match "ok: 2 tests passed", shell_output("#{bin}/heart test 2>&1")
    end
  end
end
