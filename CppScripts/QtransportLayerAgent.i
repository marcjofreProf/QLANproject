/* Author: Marc Jofre */

%module QtransportLayerAgent

%{
#define SWIG_FILE_WITH_INIT
#include "QtransportLayerAgentH.h"
#include <thread>
#include <atomic>
%}
%include "numpy.i"
%init %{
if (_import_array() < 0) { PyErr_Print(); PyErr_SetString(PyExc_ImportError, "numpy.core.multiarray failed to import"); return -1; }
%}
%apply (int* IN_ARRAY1, int DIM1) {(int* ParamsIntArray, int nIntarray)};// Follow the structure in c++ arguments
%apply (float* IN_ARRAY1, int DIM1) {(float* ParamsFloatArray, int nFloatarray)};// Follow the structure in c++ arguments
%apply (double* IN_ARRAY1, int DIM1) {(double* ParamsDoubleArray, int nDoublearray)};// Follow the structure in c++ arguments

%include "QtransportLayerAgentH.h"
using namespace nsQtransportLayerAgentH;
