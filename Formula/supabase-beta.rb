class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.24"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.24/supabase_3.7.0-beta.24_darwin_arm64.tar.gz"
      sha256 "6aaf6913206aa01ae9d4c32f6c869891ac5899fb72a95c1869d17aced281d2b5"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.24/supabase_3.7.0-beta.24_darwin_amd64.tar.gz"
      sha256 "59bbd7ad17a72d9f73c5a19579f76141f01e463040a47c3028852de0ed09ac6d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.24/supabase_3.7.0-beta.24_linux_arm64.tar.gz"
      sha256 "1cb9c37b9f1764c94bf1b15c4eeeb3a8071303ef460917caf62801dd792c9b82"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.24/supabase_3.7.0-beta.24_linux_amd64.tar.gz"
      sha256 "fa8e6c7fa25cbc03072a58e41565be7ebafbf80a0b3be1d6340832afcf8230eb"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
