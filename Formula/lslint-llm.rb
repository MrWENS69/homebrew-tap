class LslintLlm < Formula
  desc "Syntactic and semantic linter for Second Life LSL scripts"
  homepage "https://github.com/MrWENS69/DARK_LSL_AI_LLM"
  version "1.6.0"
  license "Unlicense"

  on_macos do
    on_arm do
      url "https://github.com/MrWENS69/DARK_LSL_AI_LLM/releases/download/v1.6.0/lslint_v1.6.0_macos-arm64.zip"
      sha256 "060f60c885275a7ffe2abc42d3c0f26578c08fe76f0714e4ab4bb1aba4501b3e"
    end

    on_intel do
      url "https://github.com/MrWENS69/DARK_LSL_AI_LLM/releases/download/v1.6.0/lslint_v1.6.0_macos-x64.zip"
      sha256 "ebbf4f31507ba89805aa6d256be9c44ef382352264e8bc7c8b5ba8065af95184"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MrWENS69/DARK_LSL_AI_LLM/releases/download/v1.6.0/lslint_v1.6.0_linux64.zip"
      sha256 "3fc58c54e7f35af918ccd609a59c89b096b47bc5e58f299701273fb607e55d56"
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
