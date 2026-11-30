class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.5.0-beta.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.9/supabase_3.5.0-beta.9_darwin_arm64.tar.gz"
      sha256 "946ec4b1f7e998db4fc6bd71064d988b4cf2139690e98015d3e99efbee6f4ed3"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.9/supabase_3.5.0-beta.9_darwin_amd64.tar.gz"
      sha256 "155d310b5ce6e41aa2be56d8ce40a49a4e7518cec48b97d5bee17b8f2d6edc9f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.9/supabase_3.5.0-beta.9_linux_arm64.tar.gz"
      sha256 "f8414502b139cc71fbbb47885f5dd51d766fbeae70bef77abf7acde1bd4e5015"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.9/supabase_3.5.0-beta.9_linux_amd64.tar.gz"
      sha256 "7916b3214bde2e9a78ae70335ec6b1d046a93b3a3cfdbbede227f99d2b518592"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
