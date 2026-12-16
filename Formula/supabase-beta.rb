class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.26"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.26/supabase_3.7.0-beta.26_darwin_arm64.tar.gz"
      sha256 "929c31d8738bda6ed5336b1ad3ad887de5a79f83e5c8ffb89452d4a482462905"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.26/supabase_3.7.0-beta.26_darwin_amd64.tar.gz"
      sha256 "79e79e44ba06d9f21dbc3987443635431cca90c283097001b6064a1ea971b85e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.26/supabase_3.7.0-beta.26_linux_arm64.tar.gz"
      sha256 "8dac3639b85054b96e0c18aee511eae8b3fa970bd5243446509c3ad5dd3ef330"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.26/supabase_3.7.0-beta.26_linux_amd64.tar.gz"
      sha256 "19b622f01d2a663502afc3f21778b63d7d80ab7fb831846e2c8b8dc3ed55d146"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
