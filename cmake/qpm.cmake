if(NOT DEFINED EXTERN_DIR)
    set(EXTERN_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../extern")
endif()

if(NOT DEFINED SHARED_DIR)
    set(SHARED_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../shared")
endif()

if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/../qpm_defines.cmake")
    include("${CMAKE_CURRENT_SOURCE_DIR}/../qpm_defines.cmake")
endif()
