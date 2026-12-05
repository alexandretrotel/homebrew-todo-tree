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
      sha256 "25b82eba12815bea05b91cfb8726220223de5b757d2369198081b94f11c6cb84"
    end

    on_intel do
      url "https://github.com/alexandretrotel/todo-tree/releases/download/v2.0.0/todo-tree-x86_64-apple-darwin.tar.gz"
      sha256 "bb8aa9d9ffd45cf3822a63d197a1cc025ba0ba567d471b6115ed0cd2b828748f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alexandretrotel/todo-tree/releases/download/v2.0.0/todo-tree-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "176339dff9c6929fbebe9707df47b1efb0478af638bd6bc6f3524be960aa4b48"
    end

    on_intel do
      url "https://github.com/alexandretrotel/todo-tree/releases/download/v2.0.0/todo-tree-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a051ebf42808638467c06d7acd2c5adf02685792498413f54a84dbd4ba5493a"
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
