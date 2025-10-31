
####### Expanded from @PACKAGE_INIT@ by configure_package_config_file() #######
####### Any changes to this file will be overwritten by the next CMake run ####
####### The input file was iMSTKConfig.cmake.in                            ########

get_filename_component(PACKAGE_PREFIX_DIR "${CMAKE_CURRENT_LIST_DIR}/../../../" ABSOLUTE)

macro(set_and_check _var _file)
  set(${_var} "${_file}")
  if(NOT EXISTS "${_file}")
    message(FATAL_ERROR "File or directory ${_file} referenced by variable ${_var} does not exist !")
  endif()
endmacro()

macro(check_required_components _NAME)
  foreach(comp ${${_NAME}_FIND_COMPONENTS})
    if(NOT ${_NAME}_${comp}_FOUND)
      if(${_NAME}_FIND_REQUIRED_${comp})
        set(${_NAME}_FOUND FALSE)
      endif()
    endif()
  endforeach()
endmacro()

####################################################################################

set(export_config_name "iMSTK")

set_and_check(${export_config_name}Targets "${CMAKE_CURRENT_LIST_DIR}/${export_config_name}Targets.cmake")

include(${${export_config_name}Targets})

####### Expanded from @CONFIG_CODE@ #######
set(Eigen3_DIR "C:/Libs/iMSTK-v7.0.0/build/install/share/eigen3/cmake")
set(GTest_DIR "C:/Libs/iMSTK-v7.0.0/build/install/lib/cmake/GTest")
set(TBB_DIR "C:/Libs/iMSTK-v7.0.0/build/install/lib/cmake/TBB")
set(VegaFEM_DIR "C:/Libs/iMSTK-v7.0.0/build/install/lib/cmake/VegaFEM")
set(VTK_DIR "C:/Libs/vtk-v9.1.0/build")
set(benchmark_DIR "")
# Add variables to CACHE to workaround issue related to use of
# mark_as_advanced command in FindOpenVR and described in CMP0102
# See https://cmake.org/cmake/help/latest/policy/CMP0102.html
set(OpenVR_INCLUDE_DIR "C:/Libs/iMSTK-v7.0.0/build/install/include/OpenVR" CACHE PATH "")
set(OpenVR_LIBRARY "C:/Libs/OpenVR/lib/win64/openvr_api.lib" CACHE FILEPATH "")
##################################################

set(iMSTK_ROOT ${PACKAGE_PREFIX_DIR})
set(iMSTK_DATA_DIR ${PACKAGE_PREFIX_DIR}/data)

# iMSTK settings
set(iMSTK_USE_VTK_OSMESA )
set(iMSTK_USE_RENDERING_VTK ON)
set(iMSTK_BUILD_BENCHMARK OFF)
set(iMSTK_BUILD_TESTING ON)
set(iMSTK_BUILD_VISUAL_TESTING ON)
set(iMSTK_VTK_DEPENDENCIES "ChartsCore;CommonCore;CommonDataModel;FiltersCore;FiltersExtraction;FiltersGeneral;FiltersModeling;FiltersSources;IOExport;IOImport;IOPLY;IOParallel;IOParallelXML;ImagingCore;ImagingGeneral;ImagingStencil;InteractionStyle;RenderingAnnotation;RenderingContext2D;RenderingContextOpenGL2;RenderingCore;RenderingExternal;RenderingLabel;RenderingOpenGL2;RenderingOpenVR;RenderingVolume;RenderingVolumeOpenGL2;ViewsContext2D")

set(iMSTK_USE_OpenHaptics ON)
set(iMSTK_USE_HAPLY OFF)
set(iMSTK_USE_VRPN OFF)
set(iMSTK_USE_HAPTICS ON)

# Save
set(_iMSTK_ORIG_CMAKE_DEBUG_POSTFIX ${CMAKE_DEBUG_POSTFIX})
set(_iMSTK_ORIG_CMAKE_MODULE_PATH ${CMAKE_MODULE_PATH})

set(CMAKE_DEBUG_POSTFIX d)

# Use the iMSTK modules to find all required packages
list(APPEND CMAKE_MODULE_PATH
  "${CMAKE_CURRENT_LIST_DIR}/modules"
  "C:/Libs/iMSTK-v7.0.0/CMake"
  "C:/Libs/iMSTK-v7.0.0/CMake/Utilities"
  )

include(CMakeFindDependencyMacro)

# Assimp
find_dependency( Assimp )

# Eigen3
find_dependency( Eigen3 )

# g3log
find_dependency( g3log )

# GTest
if(iMSTK_BUILD_TESTING OR iMSTK_BUILD_VISUAL_TESTING)
  find_dependency( GTest CONFIG )
endif()

# Google Benchmark
if (iMSTK_BUILD_BENCHMARK)
  find_package( benchmark REQUIRED )
endif()

# Libusb
if (iMSTK_USE_VRPN)
 
  find_dependency( Libusb )
endif()

# OpenVR
if (iMSTK_USE_RENDERING_VTK)
  find_dependency( OpenVR )
endif()

# TBB
find_dependency(TBB)

# VegaFEM
find_dependency( VegaFEM )

# VRPN
if (iMSTK_USE_VRPN)
  find_dependency( VRPN )
endif()

# VRPN
if (iMSTK_USE_HAPLY)
  find_dependency( Haply )
endif()

# OpenHaptics
if(iMSTK_USE_OpenHaptics)
  find_dependency( OpenHapticsSDK )
  add_definitions( -DiMSTK_USE_OPENHAPTICS )
endif()

# Haply
if(iMSTK_USE_HAPLY)
  find_dependency( Haply )
  add_definitions( -DiMSTK_USE_HAPLY )
endif()

# VTK
find_dependency(VTK CONFIG)
if (iMSTK_USE_RENDERING_VTK)
  find_package(vtkRenderingOpenVR QUIET)
  find_package(vtkRenderingExternal QUIET)
endif()
find_dependency(VTK COMPONENTS ${iMSTK_VTK_DEPENDENCIES})

if(iMSTK_USE_VTK_OSMESA)
  add_definitions(-DiMSTK_USE_VTK_OSMESA)
endif()

# Restore
set(CMAKE_DEBUG_POSTFIX ${_iMSTK_ORIG_CMAKE_DEBUG_POSTFIX})
set(CMAKE_MODULE_PATH ${_iMSTK_ORIG_CMAKE_MODULE_PATH})
