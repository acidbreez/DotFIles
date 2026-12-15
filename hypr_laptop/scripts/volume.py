# Volume control for Hyprland

from pipewire_python.controller import controller

global icons
icons='$HOME/.config/mako/icons'

class volume:
    def __init__(self):
        controller = Controller()
        controller.get_list_interfaces(type_interfaces = "Client", filtered_by_type = True)

class icon:
    pass