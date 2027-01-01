# Written by plainote/vesper's scripts/dev-release; each release replaces it.
cask "vesper-dev" do
  version "0.0.952"
  sha256 "f6107db4ac44f07b315995e3d7e695c44fe16e7f2f2abd9d6df3b94dcf3cf4c9"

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
