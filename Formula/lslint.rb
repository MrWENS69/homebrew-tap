class Lslint < Formula
  desc "Syntactic and semantic linter for Second Life LSL scripts"
  homepage "https://github.com/MrWENS69/DARK_LSL_AI_LLM"
  version "1.5.4"
  license "Unlicense"

  on_macos do
    on_arm do
      url "https://github.com/MrWENS69/DARK_LSL_AI_LLM/releases/download/v1.5.4/lslint_v1.5.4_macos-arm64.zip"
      sha256 "bfb1de519801f4885a12b37028748f2384e1c7ac4deabd5f339ca6e9d31eb8cc"
    end

    on_intel do
      url "https://github.com/MrWENS69/DARK_LSL_AI_LLM/releases/download/v1.5.4/lslint_v1.5.4_macos-x64.zip"
      sha256 "2833f1c75ae8295738a32ab173a6e45d0614219e6f9e3f04f8b639091f8534b4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MrWENS69/DARK_LSL_AI_LLM/releases/download/v1.5.4/lslint_v1.5.4_linux64.zip"
      sha256 "2291cc901453e3af46281e79e4f76c618cc95382b1e6271944ae3b7f49b579bc"
    end
  end

  def install
    bin.install "lslint"
    pkgshare.install "lslcheck.py", "builtins_version.txt"
    doc.install "NOTICE.md"
  end

  test do
    (testpath/"hello.lsl").write <<~LSL
      default
      {
          state_entry()
          {
              llSay(0, "Hello");
          }
      }
    LSL
    system bin/"lslint", testpath/"hello.lsl"
  end
end
