# The slate-files catalog. Translations live next to Dolphin's, one file per
# language: po/<lang>/slate-files.po. ki18n_install(po) in the top
# CMakeLists.txt builds and installs them with Dolphin's own catalogs.
#
#   cmake --build build --target slate-files-pot     refreshes po/slate-files.pot
#   cmake --build build --target slate-files-po-merge merges it into every
#                                                    po/<lang>/slate-files.po

find_program(SLATE_MSGMERGE msgmerge)

add_custom_target(slate-files-pot
    COMMAND "${CMAKE_SOURCE_DIR}/Messages.sh"
    WORKING_DIRECTORY "${CMAKE_SOURCE_DIR}"
    COMMENT "Extracting Slate strings into po/slate-files.pot"
    VERBATIM
)

if(SLATE_MSGMERGE)
    file(GLOB slate_po_files CONFIGURE_DEPENDS "${CMAKE_CURRENT_SOURCE_DIR}/*/slate-files.po")
    set(slate_merge_commands)
    foreach(po_file ${slate_po_files})
        list(APPEND slate_merge_commands
            COMMAND "${SLATE_MSGMERGE}" --quiet --update --backup=none
                    "${po_file}" "${CMAKE_CURRENT_SOURCE_DIR}/slate-files.pot")
    endforeach()
    add_custom_target(slate-files-po-merge
        ${slate_merge_commands}
        COMMENT "Merging po/slate-files.pot into the translations"
        VERBATIM
    )
    add_dependencies(slate-files-po-merge slate-files-pot)
endif()
