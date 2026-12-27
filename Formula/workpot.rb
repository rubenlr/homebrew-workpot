class Workpot < Formula
  desc "Local service and CLI that keep track of your git repositories"
  homepage "https://github.com/rubenlr/workpot"
  # The macOS tarball is the default, so that the formula has a URL on every machine. Where
  # there is no binary, `depends_on arch:` below stops the installation with the reason.
  url "https://github.com/rubenlr/workpot/releases/download/v0.2.6/workpot-0.2.6-aarch64-apple-darwin.tar.gz"
  sha256 "682723153a7b182e4f4b460108a0273c7f4dadc5e86024da32024be11604d779"
  license "Unlicense"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/rubenlr/workpot/releases/download/v0.2.6/workpot-0.2.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f19557cd94f827f310b1a3ce7767261b6dab791738c5fac6b11cd5c4a667ef0f"
    end
  end

  def install
    bin.install "workpot"
  end

  service do
    run [opt_bin/"workpot", "serve"]
    keep_alive true
    environment_variables PATH: std_service_path_env
    log_path var/"log/workpot.log"
    error_log_path var/"log/workpot.log"
  end

  test do
    assert_equal "workpot #{version}", shell_output("#{bin}/workpot --version").strip
  end
end
