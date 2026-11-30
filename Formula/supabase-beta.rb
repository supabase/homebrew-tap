class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.5.0-beta.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.11/supabase_3.5.0-beta.11_darwin_arm64.tar.gz"
      sha256 "4a6ed185baee8f918a456f054deb4ba82cf78d444305b7a2bd33edf19fb2320f"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.11/supabase_3.5.0-beta.11_darwin_amd64.tar.gz"
      sha256 "3de650260913c5cbd87d9abeedd3e4811435a2abd8481d6900085b8e153484a6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.11/supabase_3.5.0-beta.11_linux_arm64.tar.gz"
      sha256 "ce74216ee1699aacb47969ea0feb8ca24e23bc9596726bfc4640a8e3f54b7447"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.11/supabase_3.5.0-beta.11_linux_amd64.tar.gz"
      sha256 "6b584768ea4e5112c6c3d0632510bbfd305cf5898668992c9377f1ccadbb5db2"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
