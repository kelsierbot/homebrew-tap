class PetParty < Formula
  include Language::Python::Virtualenv

  desc "Pixel pets and agent tools for the Herdr terminal"
  homepage "https://github.com/kelsierbot/pet-party-for-herdr"
  url "https://github.com/kelsierbot/pet-party-for-herdr/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "461c02a71c4c48e4981bd04568b8c017b4e97055725086fdd99ec2beaad6750e"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  def caveats
    <<~EOS
      Pet Party is terminal only. It needs Herdr TUI (the `herdr` terminal
      program) and does not work with any Herdr desktop or phone GUI app.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pet-party --version")
    assert_match "--plain", shell_output("#{bin}/pet-party demo --help")
    assert_match "PET PARTY / AGENT LOG", shell_output("#{bin}/pet-party demo --plain")
  end
end
