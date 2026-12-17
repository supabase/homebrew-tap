class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0-beta.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.3/supabase_3.8.0-beta.3_darwin_arm64.tar.gz"
      sha256 "df754ce454a0415220f0177d967f58d3080ef0ae8d827aa94c4d2150a1fe75df"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.3/supabase_3.8.0-beta.3_darwin_amd64.tar.gz"
      sha256 "7d97c49c0f4ba690428393a14a76c40da237ec391ca01d137948342df4ccb9d2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.3/supabase_3.8.0-beta.3_linux_arm64.tar.gz"
      sha256 "f973a7c2e8e731a5c5ec57a73210d83a8ef9b484a4a08cfe1ec52e2440fa2ef6"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.3/supabase_3.8.0-beta.3_linux_amd64.tar.gz"
      sha256 "02b7b2ef6d11cdb7ed24611e796516e6b895fac1658515c207d46f83835568fe"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
