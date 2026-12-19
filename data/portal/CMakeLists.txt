# What makes the system use slate-files-portal: the portal backend, its D-Bus
# and systemd entries, the portal preference, the session setting that sends
# Qt and GTK apps to the portal, and the app started for a file no app opens.
set(SLATE_PORTAL_BINARY "${CMAKE_INSTALL_PREFIX}/libexec/slate-files-portal")

install(FILES slate-files.portal DESTINATION ${KDE_INSTALL_DATADIR}/xdg-desktop-portal/portals)

configure_file(org.freedesktop.impl.portal.desktop.slatefiles.service.in org.freedesktop.impl.portal.desktop.slatefiles.service @ONLY)
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/org.freedesktop.impl.portal.desktop.slatefiles.service DESTINATION ${KDE_INSTALL_DBUSSERVICEDIR})

configure_file(slate-files-portal.service.in slate-files-portal.service @ONLY)
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/slate-files-portal.service DESTINATION lib/systemd/user)

configure_file(org.slate.files.openwith.desktop.in org.slate.files.openwith.desktop @ONLY)
configure_file(org.slate.files.dialogs.desktop.in org.slate.files.dialogs.desktop @ONLY)
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/org.slate.files.openwith.desktop
              ${CMAKE_CURRENT_BINARY_DIR}/org.slate.files.dialogs.desktop
        DESTINATION ${KDE_INSTALL_APPDIR})

install(FILES 60-slate-file-dialogs.conf DESTINATION lib/environment.d)
install(FILES portals.conf DESTINATION ${KDE_INSTALL_CONFDIR}/xdg-desktop-portal)
