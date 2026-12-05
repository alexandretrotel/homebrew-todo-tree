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
      url "https://github.com/alexandretrotel/todo-tree/releases/download/v1.1.1/todo-tree-aarch64-apple-darwin.tar.gz"
      sha256 "f0c34719493a5e085085906dca66d50bda832eac10c205284e9395185aef3baa"
    end

    on_intel do
      url "https://github.com/alexandretrotel/todo-tree/releases/download/v1.1.1/todo-tree-x86_64-apple-darwin.tar.gz"
      sha256 "9df8209e80b12cde5cdedf1fe1eb05de1457792f09edf4849c6fd9940694c642"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alexandretrotel/todo-tree/releases/download/v1.1.1/todo-tree-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "652365c4cb2771f850cd6b90d10626786f1686f70779265dac1af8e986e1d35d"
    end

    on_intel do
      url "https://github.com/alexandretrotel/todo-tree/releases/download/v1.1.1/todo-tree-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8c61ec17ea5f8eef654d1b4afb43ac7af48001d42745c2b35a7a5bec753c257e"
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
