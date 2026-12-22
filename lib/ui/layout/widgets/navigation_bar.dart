import 'package:material_ui/material_ui.dart';
import 'package:squarewave/domain/models/library.dart';
import 'package:squarewave/ui/layout/models/view_item.dart';

class NavigationBar extends StatefulWidget {
  const NavigationBar({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final ViewItem selected;
  final ValueChanged<ViewItem> onSelected;

  @override
  State<NavigationBar> createState() => _NavigationBarState();
}

class _NavigationBarState extends State<NavigationBar> {
  static const double minWidth = 70;
  static const double maxWidth = 400;

  bool isCollapsed = false;
  bool isDragging = false;
  double width = 250;
  double widthOnDragStart = 0;
  Library? selectedLibrary;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Row(
      children: [
        AnimatedContainer(
          duration: isDragging ? .zero : const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          width: isCollapsed ? minWidth : width,
          child: Material(
            color: colors.surfaceContainer,
            child: Padding(
              padding: .symmetric(vertical: 10),
              child: Column(
                spacing: 15,
                children: [
                  Padding(
                    padding: .symmetric(horizontal: 10),
                    child: Row(
                      mainAxisAlignment: .center,
                      children: [
                        if (!isCollapsed)
                          const Expanded(
                            child: Padding(
                              padding: .only(left: 7, right: 5),
                              child: Text(
                                "Squarewave",
                                maxLines: 1,
                                softWrap: false,
                                overflow: .ellipsis,
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: .bold,
                                ),
                              ),
                            ),
                          ),

                        IconButton(
                          onPressed: () {
                            setState(() {
                              isCollapsed = !isCollapsed;
                            });
                          },
                          icon: Icon(Icons.menu),
                        ),
                      ],
                    ),
                  ),

                  if (!isCollapsed)
                    Padding(
                      padding: .symmetric(horizontal: 10),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          return DropdownMenu<Library>(
                            width: constraints.maxWidth,
                            expandedInsets: .zero,
                            dropdownMenuEntries: [
                              // Placeholders
                              DropdownMenuEntry(
                                value: Library(name: "Master"),
                                label: "Master",
                              ),
                              DropdownMenuEntry(
                                value: Library(name: "Music"),
                                label: "Music",
                              ),
                              DropdownMenuEntry(
                                value: Library(name: "Audio dramas"),
                                label: "Audio dramas",
                              ),
                              DropdownMenuEntry(
                                value: Library(name: "My iPhone"),
                                label: "My iPhone",
                              ),
                            ],
                            label: const Text(
                              "Library",
                              maxLines: 1,
                              softWrap: false,
                              overflow: .ellipsis,
                            ),
                            onSelected: (library) {
                              setState(() => selectedLibrary = library);
                            },
                          );
                        },
                      ),
                    ),

                  Column(
                    children: [
                      for (final viewItem in ViewItem.values)
                        ListTile(
                          contentPadding: isCollapsed ? EdgeInsets.zero : null,
                          leading: isCollapsed ? null : Icon(viewItem.iconData),
                          title: isCollapsed
                              ? Center(child: Icon(viewItem.iconData))
                              : Text(
                                  viewItem.title,
                                  maxLines: 1,
                                  softWrap: false,
                                  overflow: .ellipsis,
                                ),
                          selected: widget.selected == viewItem,
                          onTap: () {
                            setState(() => widget.onSelected(viewItem));
                          },
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),

        MouseRegion(
          cursor: isCollapsed ? .defer : SystemMouseCursors.resizeColumn,
          child: GestureDetector(
            behavior: .translucent,
            onHorizontalDragStart: (_) {
              setState(() {
                isDragging = true;
                widthOnDragStart = width;
              });
            },
            onHorizontalDragUpdate: (details) {
              setState(() {
                width = (width + details.delta.dx).clamp(minWidth, maxWidth);
              });
            },
            onHorizontalDragEnd: (_) {
              setState(() {
                isDragging = false;

                if (width == minWidth) {
                  setState(() {
                    isCollapsed = true;
                    width = widthOnDragStart;
                  });
                }
              });
            },
            child: SizedBox(width: 4, height: double.infinity),
          ),
        ),
      ],
    );
  }
}
