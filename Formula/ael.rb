class Ael < Formula
  include Language::Python::Virtualenv

  desc "Universal Hybrid Frontier Context & API Accelerator powered by ISOM-R2"
  homepage "https://github.com/prannesshkva/ael"
  url "https://files.pythonhosted.org/packages/49/5b/f2f535d79936719b0760ae04eda4c15fd42e7c41adc9158ae9170aaed6e0/ael_engine-2.3.0.tar.gz"
  sha256 "bf888df1dba3fa1fc4f847132e4060dcdbc80ca0716d6b70c21854183f1fc32d"
  license "AGPL-3.0-or-later"

  depends_on "python@3.11"

  def install
    venv = virtualenv_create(libexec, "python3.11")
    system libexec/"bin/pip", "install", "--no-cache-dir", "."
    bin.install_symlink libexec/"bin/ael"
  end

  test do
    output = shell_output("#{bin}/ael info")
    assert_match "2.3.0", output
  end
end
