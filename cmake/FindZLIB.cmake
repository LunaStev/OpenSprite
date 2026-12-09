if(TARGET zlibstatic)
    set(ZLIB_FOUND TRUE)
    set(ZLIB_LIBRARIES zlibstatic)

    set(ZLIB_INCLUDE_DIRS
            "${CMAKE_SOURCE_DIR}/third_party/zlib"
            "${CMAKE_BINARY_DIR}/third_party/zlib"
    )

    set(ZLIB_VERSION "1.4")
    set(ZLIB_VERSION_STRING "${ZLIB_VERSION}")

    if(NOT TARGET ZLIB::ZLIB)
        add_library(ZLIB::ZLIB ALIAS zlibstatic)
    endif()

    return()
endif()

include("${CMAKE_ROOT}/Modules/FindZLIB.cmake")