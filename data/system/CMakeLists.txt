# What hides the system's own partitions (This PC): a udev rule and the
# helper it calls.
install(FILES 90-slate-hide-system.rules DESTINATION lib/udev/rules.d)
install(PROGRAMS slate-is-system-dm DESTINATION lib/slate/udev)

# No /.hidden: every folder of the Slate drive stays visible (owner's choice).
