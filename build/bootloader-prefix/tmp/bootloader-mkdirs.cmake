# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION 3.5)

# If CMAKE_DISABLE_SOURCE_CHANGES is set to true and the source directory is an
# existing directory in our source tree, calling file(MAKE_DIRECTORY) on it
# would cause a fatal error, even though it would be a no-op.
if(NOT EXISTS "D:/Program Files/espIDF/v5.5.1/esp-idf/components/bootloader/subproject")
  file(MAKE_DIRECTORY "D:/Program Files/espIDF/v5.5.1/esp-idf/components/bootloader/subproject")
endif()
file(MAKE_DIRECTORY
  "D:/project_files/esp32_project/esp32s3-board/helloworld/build/bootloader"
  "D:/project_files/esp32_project/esp32s3-board/helloworld/build/bootloader-prefix"
  "D:/project_files/esp32_project/esp32s3-board/helloworld/build/bootloader-prefix/tmp"
  "D:/project_files/esp32_project/esp32s3-board/helloworld/build/bootloader-prefix/src/bootloader-stamp"
  "D:/project_files/esp32_project/esp32s3-board/helloworld/build/bootloader-prefix/src"
  "D:/project_files/esp32_project/esp32s3-board/helloworld/build/bootloader-prefix/src/bootloader-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "D:/project_files/esp32_project/esp32s3-board/helloworld/build/bootloader-prefix/src/bootloader-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "D:/project_files/esp32_project/esp32s3-board/helloworld/build/bootloader-prefix/src/bootloader-stamp${cfgdir}") # cfgdir has leading slash
endif()
