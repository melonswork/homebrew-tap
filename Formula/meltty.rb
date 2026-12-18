class Meltty < Formula
  desc "GPU-accelerated terminal emulator with splits and graphics"
  homepage "https://github.com/melonswork/meltty"
  url "https://github.com/melonswork/meltty/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "d69a81206c205840267b0831209ac2934995dd67c0eae6b92711abe1eeef0227"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/melonswork/meltty.git", branch: "main"

  depends_on "rust" => :build
  depends_on macos: :monterey

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/meltty", root: buildpath/"cargo")
    # The app bundle, as `mise run install` makes it: notifications and the
    # icat and imgcat commands need it.
    app = prefix/"meltty.app"
    system "packaging/macos/make-app", buildpath/"cargo/bin/meltty", version.to_s, app
    bin.install_symlink app/"Contents/MacOS/meltty"
  end

  def caveats
    <<~EOS
      meltty.app is in #{opt_prefix}. To start it from /Applications too:
        ln -sfn #{opt_prefix}/meltty.app /Applications/meltty.app
    EOS
  end

  test do
    assert_match(/^meltty \d+\.\d+\.\d+/, shell_output("#{bin}/meltty --version"))
    (testpath/"meltty.toml").write "theme = \"meltty Dark\"\n"
    system bin/"meltty", "--check-config", "--config", testpath/"meltty.toml"
  end
end
