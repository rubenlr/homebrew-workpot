class WorkpotGit < Formula
  desc "Git commands that update branches and delete finished ones"
  homepage "https://github.com/rubenlr/workpot/blob/master/docs/git-commands.md"
  # The macOS tarball is the default, so that the formula has a URL on every machine. Where
  # there is no binary, `depends_on arch:` below stops the installation with the reason.
  url "https://github.com/rubenlr/workpot/releases/download/v0.2.12/workpot-git-0.2.12-aarch64-apple-darwin.tar.gz"
  sha256 "581f0e1e60405117859ed818b8e2ee1c56e586ce8d75446954ebe44c0856da09"
  license "Unlicense"

  # The commands need git 2.39, which macOS ships since Sonoma. On Linux the git of the
  # distribution may be older.
  uses_from_macos "git", since: :sonoma

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/rubenlr/workpot/releases/download/v0.2.12/workpot-git-0.2.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "905802988f0852ddce20c7d0791ff6bc7ca6e980b3342a86e574d67b33fd3e2b"
    end
  end

  def install
    bin.install Dir["bin/*"]
    man1.install Dir["man/man1/*"]
  end

  test do
    commands = bin.glob("git-*")
    refute_empty commands
    commands.each do |command|
      name = command.basename.to_s
      assert_equal "#{name.tr("-", " ")} #{version}", shell_output("#{command} --version").strip
      assert_path_exists man1/"#{name}.1"
    end
  end
end
