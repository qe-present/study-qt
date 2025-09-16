cmake_minimum_required(VERSION 3.16)
project(start VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

# ① 增加 Core5Compat 组件
find_package(Qt6 REQUIRED COMPONENTS Quick Core5Compat)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(apprectangle
    main.cpp
)

qt_add_qml_module(apprectangle
    URI rectangle
    VERSION 1.0
    QML_FILES
        Main.qml
        QML_FILES IRect.qml
        QML_FILES ProgressBar.qml
RESOURCES README.md
)

set_target_properties(apprectangle PROPERTIES
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

# ② 链接 Core5Compat
target_link_libraries(apprectangle
    PRIVATE Qt6::Quick Qt6::Core5Compat
)

include(GNUInstallDirs)
install(TARGETS apprectangle
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
