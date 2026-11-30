class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.5.0-beta.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.12/supabase_3.5.0-beta.12_darwin_arm64.tar.gz"
      sha256 "797a781e98b9c1433cb87f9fe8c8d83dfcad6840a824efe4fdc3397b0758e369"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.12/supabase_3.5.0-beta.12_darwin_amd64.tar.gz"
      sha256 "8ec34d3f90cb7971b3a9130c38920eaa0007fc0ac0efc4ee18c6e5d49fb60309"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.12/supabase_3.5.0-beta.12_linux_arm64.tar.gz"
      sha256 "506269feaf639f8de7cc7d4b03840bbac886b0f4af4fde801adeaea988f7bb13"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.12/supabase_3.5.0-beta.12_linux_amd64.tar.gz"
      sha256 "004d6b78dd11ffc45eee9a931a01cbd9ede103e898b043a05a9d8ec0b6d5b081"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
