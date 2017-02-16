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

# Migrate test system

We need to move the current tests to a testing framework like googletests, for a series of reasons.

First of all, performance. The tests are currently executed by generating strings of hexadecimal representation of floating point (FP) numbers to and executable generated from `iut.c` that translates the sequence of chars into a FP number. This is slower than just using the initial FP number directly in a single tester executable.

Secondly, the test system uses it's own error checking and reporting system that, although effective, makes testing specific functions hard. Using googletest would give us for free the selective runs of tests and would allow also in focusing on writing the tests and avoid taking care of the error reporting functions too.

Finally, once the migration to `cmake` is completed, having a single executable that runs the tests will make easier to maintain the `check` target of the `cmake` configuration. 