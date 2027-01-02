# Written by plainote/vesper's scripts/dev-release; each release replaces it.
cask "vesper-dev" do
  version "0.0.959"
  sha256 "9788cb0ea9d67a5eb5fc479f3db570ba58997f4f3c05c8e93ce5ceb923d08258"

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
