class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.13/supabase_3.6.0-beta.13_darwin_arm64.tar.gz"
      sha256 "7ecada8c1af50d7964123d6f965c4b57fb0ecd7d6d88f2f46189b4e9ed5adfcc"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.13/supabase_3.6.0-beta.13_darwin_amd64.tar.gz"
      sha256 "aabf7dd27fbaa5f327250674ecbc4132edf3d297340fdf973f23835ba7fd2b55"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.13/supabase_3.6.0-beta.13_linux_arm64.tar.gz"
      sha256 "d2026264e307b55c1dd94831f2474adc097ccb3927ef244b80e77f0526e76c01"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.13/supabase_3.6.0-beta.13_linux_amd64.tar.gz"
      sha256 "c754867ffb500c11dbc1049607028319f1ed694bb5d4b8bb239c44e49a920525"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
