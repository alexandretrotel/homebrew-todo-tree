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
      url "https://github.com/alexandretrotel/todo-tree/releases/download/v2.0.0/todo-tree-aarch64-apple-darwin.tar.gz"
      sha256 "021d8ee300a55401d3a874f13a90936e4aa1a98bcf938d380414dfc59cd6a982"
    end

    on_intel do
      url "https://github.com/alexandretrotel/todo-tree/releases/download/v2.0.0/todo-tree-x86_64-apple-darwin.tar.gz"
      sha256 "42d1c8c9cb6d8c3d6b9094acdfe7cad59c42996df3c2344c98fe94718dfb6f87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alexandretrotel/todo-tree/releases/download/v2.0.0/todo-tree-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7fb1751c7e3a5791b55b1262dfaba806e0ec924438eddac977e610e8973dcfd2"
    end

    on_intel do
      url "https://github.com/alexandretrotel/todo-tree/releases/download/v2.0.0/todo-tree-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e81a62599ac20ba30ead8b3a0f0ac57254335742c3e7367baca50dcf4c8cb4cb"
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
