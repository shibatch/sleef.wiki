# Migrate build system to cmake
 
The build system currently uses a multitude of Makefiles that are target-dependent and have become difficult to maintain.
We would like to remove these makefiles and replace them with a `cmake` configurations.

Ideally, the cmake invocation that configures the build should look as follows:

    > cmake /path/to/sleef/sources/ -DENABLE_VECTOR_EXTENSION

where `ENABLE_VECTOR_EXTENSION` is one of the defines currently used in the makefiles, e.g.:

    ENABLE_SSE2
    ENABLE_AVX
    ENABLE_NEON32
    etc...

The `cmake` configuration script will take care of the following:

1. set up the correct compiler flags for the target vector extension;
2. ensure the compiler supports the flags needed by the vector extension by invoking the `cmake` macro `try_compile`;
3. when compiling natively, ensure that the tests can run on the host by invoking the `cmake` macro `try_run`.

The `CMakeLists.txt` configuration file will define 2 targets:

1. `all` -> default target that build the library `.so` file.
2. `check` -> test target that builds and execute the tests for the target vector extension.