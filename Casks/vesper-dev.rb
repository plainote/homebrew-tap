# Written by plainote/vesper's scripts/dev-release; each release replaces it.
cask "vesper-dev" do
  version "0.0.937"
  sha256 "a8f1c6d723f4985d479ec8ace259bb3516b73cb66e755647f954dad587e1d259"

  url "https://github.com/plainote/vesper-releases/releases/download/v#{version}/Vesper-Dev-#{version}.zip"
  name "Vesper Dev"
  desc "Development build of Vesper, the command bar"
  homepage "https://github.com/plainote/vesper"

  depends_on macos: :ventura

  app "Vesper Dev.app"
  binary "#{appdir}/Vesper Dev.app/Contents/Resources/vesper-cli", target: "vesper-dev"

  # The owner, Dec 20, 2026: "brew script should handle quarantine" (ADR-0096). Only this app's
  # installed bundle, by its exact path; the sha256 above still pins the download. An absent
  # mark or a failing tool never fails the install (must_succeed: false).
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Vesper Dev.app"],
        must_succeed: false,
        print_stderr: false
  end
end
