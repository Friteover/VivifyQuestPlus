# Utility helpers for the Vivify build.
function(RECURSE_FILES resultVar)
    set(files)
    foreach(pattern IN LISTS ARGN)
        file(GLOB_RECURSE matched ${pattern})
        list(APPEND files ${matched})
    endforeach()
    set(${resultVar} ${files} PARENT_SCOPE)
endfunction()
