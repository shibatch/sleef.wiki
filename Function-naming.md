# Naming

Human-friendly name : \<atr\>\_\<brand\>\_\<C99name\>[\<type\>\<vlen\>]

example : cd9inu3z\_Sleef\_sin

example : cd9inu3z\_Sleef\_sind2

Compiler-friendly name : \_ZGV\<arch\>[M|N]\<VLEN\>\<input parameters\>\_\<atr\>\_\<brand\>\_\<C99name\>

example : _ZGVbN2v\_cd9inu3z\_Sleef\_sin

Sleef exports the following names

```
cdainu3z_Sleef_sin
cdainu3z_Sleef_sind1
cdainu3z_Sleef_sind1_u35
cdainu3z_Sleef_sind1_u35sse4

cdainu3z_Sleef_sind2
cdainu3z_Sleef_sind2_u35
cdainu3z_Sleef_sind2_u35sse4
_ZGVbN2v_cd9inu3z_Sleef_sin
```

## Attributes

```
c  : consistent mode w/o FMA
d# : domain of each argument
e  : enable errno
f  : consistent mode w/ FMA
i  : honor Infs
m  : mask
n  : honor NaNs
r  : enable rounding modes
s  : enable signalling NaNs
u# : ulp
z  : enable signed zeros

#  : 0-9a-zA-T, each represents a number from 0 to 55. Y and Z mean undefined and infinite, respectively.
```

### Domain

Number indicates log2 of exponent

```
d0 : 2^2^0 [-2, 2]
d1 : 2^2^1 [-4, 4]
d2 : 2^2^2 [-16, 16]
d3 : 2^2^3 [-256, 256]
d9 : 2^2^9 1.34e+154
dZ : infinite (default)
```

### Accuracy in ULP

```
u0 : Correctly rounded
u1 : (0.5, 1.0] (default)
u2 : (1.0, 2.0]
u3 : (2.0, 4.0]
u4 : (4.0, 8.0]
```
