class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.7/supabase_3.7.0-beta.7_darwin_arm64.tar.gz"
      sha256 "780eebcb192b42c0b982efd5fee8599a040330d863d038a46726932f760547e6"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.7/supabase_3.7.0-beta.7_darwin_amd64.tar.gz"
      sha256 "be9d63d204946ad660ffb9e1df35dc1c98e338bc11506001a5137939da49b06a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.7/supabase_3.7.0-beta.7_linux_arm64.tar.gz"
      sha256 "772aa3fa3c01c4e6f71c6db6c871fb086e11968bae854ae7e663368b1489e750"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.7/supabase_3.7.0-beta.7_linux_amd64.tar.gz"
      sha256 "7a545d731aabf8fec86cd1933150059b004392ba1f72aa71bcad330d138872c1"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
