# vim: set ft=bash ts=3 sw=3 expandtab:
# Install this checkout as a uv tool for the current user, replacing any existing install

command_uvtoolinstall() {
   uv tool install --force --reinstall .
   if [ $? != 0 ]; then
      echo "Command failed: uv tool install"
      exit 1
   fi

   echo "Installed into: $(uv tool dir --bin)  (make sure this directory is on your PATH)"
}
