class TodoTree < Formula
  desc "Command-line tool to find and display TODO-style comments in your codebase"
  homepage "https://github.com/alexandretrotel/todo-tree"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/alexandretrotel/todo-tree/releases/download/v3.0.0/todo-tree-aarch64-apple-darwin.tar.gz"
      sha256 "9da661f01a4e2a9d1f78133e8cf374fa76f23d2684518355a1014ee698c30890"
    end

    on_intel do
      url "https://github.com/alexandretrotel/todo-tree/releases/download/v3.0.0/todo-tree-x86_64-apple-darwin.tar.gz"
      sha256 "87a92c77db5c03342c2f24c9f82c0c9e8b3d6750fa59640ffe8d1e1c9bdfe3ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alexandretrotel/todo-tree/releases/download/v3.0.0/todo-tree-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "92f884859cf835fd2c0c924639fbda1f6d5c3eb439a743270f991a2fa3ee3ef0"
    end

    on_intel do
      url "https://github.com/alexandretrotel/todo-tree/releases/download/v3.0.0/todo-tree-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f48f835878b2e74cd5ebc2cf9e3d4ac8cb54aed3a95077ec888e573bf525f07b"
    end
  end

  def install
    bin.install "todo-tree"
    bin.install "tt"

    generate_completions_from_executable(bin/"todo-tree", "completions")
    generate_completions_from_executable(bin/"tt", "completions", base_name: "tt")
    (man1/"todo-tree.1").write Utils.safe_popen_read(bin/"todo-tree", "man")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/todo-tree --version")

    (testpath/"main.rs").write "// TODO: ship it\n"
    output = shell_output("#{bin}/tt list --json #{testpath}")
    assert_match "ship it", output
  end
end
