class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.27"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.27/supabase_3.6.0-beta.27_darwin_arm64.tar.gz"
      sha256 "3ee8688b50514d0f219902e59178d187935e2dad716641c038bf83cff94f9491"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.27/supabase_3.6.0-beta.27_darwin_amd64.tar.gz"
      sha256 "61c1b99022be7fed85464acaa95061eee811b2965ff424e1afbd2756ff977625"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.27/supabase_3.6.0-beta.27_linux_arm64.tar.gz"
      sha256 "afc1c2c61bfdca518075c461f11ed8df1866ba15df843f025456a9717e14c680"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.27/supabase_3.6.0-beta.27_linux_amd64.tar.gz"
      sha256 "4a9bd9f4d08582d8f082fafbeb76609d846dfd088f3d686060b1d55cfdd1c346"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
