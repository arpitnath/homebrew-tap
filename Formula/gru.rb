class Gru < Formula
  desc "Command-line API client for coding agents that runs Bruno YAML collections"
  homepage "https://github.com/arpitnath/gru"
  url "https://github.com/arpitnath/gru/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "297cf5dcb3582fcfbe614076b74f2b24d7854712a56c717f2c9ae7ba9cd9568a"
  license "MIT"
  head "https://github.com/arpitnath/gru.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args, "./cmd/gru"
  end

  test do
    assert_match "run Bruno API collections", shell_output("#{bin}/gru --help")
  end
end
