class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.5.0-beta.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.13/supabase_3.5.0-beta.13_darwin_arm64.tar.gz"
      sha256 "11bbfa07caa3f6785aaa49da167643bc32d4f28568b1b45a28e879a42b912481"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.13/supabase_3.5.0-beta.13_darwin_amd64.tar.gz"
      sha256 "74ac4ceae198c6238ac3f22aa7baeadd17cc612cc22d7c7c0606f89ef4db6879"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.13/supabase_3.5.0-beta.13_linux_arm64.tar.gz"
      sha256 "9be361826a738718cf77fb1487030a7a89d4af83dc31e7dd14f9349720db28bd"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.13/supabase_3.5.0-beta.13_linux_amd64.tar.gz"
      sha256 "e1504d5df41f13b4aeb7ca5dd1cc6668480ab541dea5357cdfa8b23c38a272c5"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
