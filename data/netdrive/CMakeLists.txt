# Map network drive: who may run the mount helper, and what reconnects the
set(SLATE_LIBEXEC "${CMAKE_INSTALL_PREFIX}/libexec")
# drives at sign-in.
configure_file(org.slate.files.network-drive.policy ${CMAKE_CURRENT_BINARY_DIR}/org.slate.files.network-drive.policy @ONLY)
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/org.slate.files.network-drive.policy DESTINATION ${KDE_INSTALL_DATADIR}/polkit-1/actions)

configure_file(slate-files-netdrives.desktop.in ${CMAKE_CURRENT_BINARY_DIR}/slate-files-netdrives.desktop @ONLY)
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/slate-files-netdrives.desktop DESTINATION ${KDE_INSTALL_AUTOSTARTDIR})
