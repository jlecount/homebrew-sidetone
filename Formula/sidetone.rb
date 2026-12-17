class Sidetone < Formula
  include Language::Python::Virtualenv

  desc "CW sidetone for LaKey USB paddles"
  homepage "https://github.com/jlecount/sidetone"
  url "https://github.com/jlecount/sidetone/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "063bac721aebbc7bec8e44c20ba5ecee823a6bb2a183b115787bbf8975950e40"
  license "MIT"

  depends_on "pkgconf" => :build
  depends_on "hidapi"
  depends_on "numpy"
  depends_on "portaudio"
  depends_on "python@3.15"

  resource "cffi" do
    url "https://files.pythonhosted.org/packages/9e/ef/008a1939e372c06329a3fce4279c02f328488f3526744906eeec3da7ad5f/cffi-2.1.1.tar.gz"
    sha256 "dd31f52ea1086513bb9df30f8fcee9b8918323ae067a3d5b78bc826a000712be"
  end

  resource "hidapi" do
    url "https://files.pythonhosted.org/packages/c0/9a/ee9ba032dd4461652ed0e4b58db9da04a6747f79a5841a0c0fc5ae1def67/hidapi-0.16.0.tar.gz"
    sha256 "b5c05863d2beacd47a859b2ea161852e5b7e08ef18430fe8f305ec5283132cdc"
  end

  resource "pycparser" do
    url "https://files.pythonhosted.org/packages/cb/27/eeb9f307bf07060f3d9f9aa0fb8c15b01bdfded0a941e4b2719c7f94cacd/pycparser-3.12.tar.gz"
    sha256 "f03387877eab82ce01bbdfd0ba7252ee55a90b1c708d5129e2ce915475cf1db6"
  end

  resource "sounddevice" do
    url "https://files.pythonhosted.org/packages/ec/db/0c890e2d9aab9ba284021efc02e1d3aebfecab1b611762d7434602209bcf/sounddevice-0.5.6.tar.gz"
    sha256 "8ec9fbfde2e32f020b167e348f3ab3bac6625a5f15af524d790108ac7147a410"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "usage: sidetone", shell_output("#{bin}/sidetone --help")
  end
end
