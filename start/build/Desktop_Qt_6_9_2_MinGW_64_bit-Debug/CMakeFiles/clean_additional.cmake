# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appstart_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appstart_autogen.dir\\ParseCache.txt"
  "appstart_autogen"
  )
endif()
