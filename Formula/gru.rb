class Gru < Formula
  desc "Command-line API client for coding agents that runs Bruno YAML collections"
  homepage "https://github.com/arpitnath/gru"
  url "https://github.com/arpitnath/gru/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "35de7134b6d5433aa36cdd7fea4fa518d21e69d31da1630a325ad5e41721a693"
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
