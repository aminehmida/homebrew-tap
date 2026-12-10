# Homebrew formula TEMPLATE for roam. It installs the prebuilt release binary.
#
# This file is not used by Homebrew directly. The release workflow
# (.github/workflows/release.yml) fills the @@...@@ placeholders and attaches
# the result to the release as roam.rb; the tap (aminehmida/homebrew-tap)
# copies it to Formula/roam.rb. See packaging/homebrew/README.md.
#
#   aminehmida/roam                        GitHub "<owner>/<repo>" of roam
#   0.1.0                     release version without the "v" (0.1.0)
#   @@SHA256_<TARGET>@@             sha256 of roam-<version>-<target>.tar.gz
class Roam < Formula
  desc "Move folders between machines with their tool profiles and agent sessions"
  homepage "https://github.com/aminehmida/roam"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/aminehmida/roam/releases/download/v0.1.0/roam-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "d1e632a5ba017b9273158eebc3dda44944fd8d51fe2d0489e5d44af30f85bc2b"
    end
    on_intel do
      url "https://github.com/aminehmida/roam/releases/download/v0.1.0/roam-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "25b841c518a4da84b977664372488ee9e6908b719f631ec3bb806409c0b4b6d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aminehmida/roam/releases/download/v0.1.0/roam-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "df8a16dffb220bd9fc2261f307eb908ed256d9350d9ff61d1fd3d7eebd237e8d"
    end
    on_intel do
      url "https://github.com/aminehmida/roam/releases/download/v0.1.0/roam-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "936b85fef2d4074d4405ad304579ea08b702c6c6aa892ace66adab5a9b3679ab"
    end
  end

  def install
    bin.install "roam"
  end

  service do
    run [opt_bin/"roam", "daemon"]
    keep_alive true
    log_path var/"log/roam.log"
    error_log_path var/"log/roam.log"
  end

  def caveats
    <<~EOS
      roam controls an existing Syncthing install over its REST API.
      Install and start Syncthing first if you don't have it, for example:
        brew install syncthing && brew services start syncthing

      Then set up this machine:
        roam setup

      and add the shell hook to ~/.zshrc (use `bash` in ~/.bashrc):
        eval "$(roam hook zsh)"

      `roam setup` installs its own login service that runs `roam daemon`
      (launchd on macOS, a systemd user unit on Linux).
      Use either that or `brew services start roam`, not both.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/roam --version")
  end
end
