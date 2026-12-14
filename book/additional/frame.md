---
jupytext:
  text_representation:
    extension: .md
    format_name: myst
    format_version: 0.13
    jupytext_version: 1.17.2
kernelspec:
  display_name: base
  language: python
  name: python3
---

```{margin}

::::::{attention}
These pages shows a preview of the assignment. Please work locally on the assignment based on [this repository](https://github.com/CIEM5000-TU-Delft/assignments_2027).
::::::

```

# Frame

```{custom_download_link} ./frame.md
:text: ".md:myst"
:replace_default: "False"
```

```{custom_download_link} https://github.com/CIEM5000-TU-Delft/assignments_2027
:text: "Repository practice assignments"
:replace_default: "False"
```

Given is the following beam {cite:p}`additional_Hans`:

```{figure} https://raw.githubusercontent.com/ibcmrocha/public/main/framesimpler.png
:class: sticky-margin
:align: center
:width: 400
```

With:
- $EI = 3000$
- $q = 12$
- $EA = \infty$


```{exercise-start} Frame
:label: exercise_frame
:nonumber: true
```

Solve this problem by simplifying the stiffness matrix first.

```{code-cell} ipython3
:tags: [thebe-remove-input-init, disable-execution-page]

import matplotlib as plt
import numpy as np
sys.path.insert(1, '/matrixmethod_solution')
import matrixmethod_solution as mm
%config InlineBackend.figure_formats = ['svg']
```

```{code-cell} ipython3
:tags: [disable-execution-cell]

import numpy as np
import matplotlib as plt
import matrixmethod as mm
%config InlineBackend.figure_formats = ['svg']
```

```{code-cell} ipython3
#YOUR_CODE_HERE
```

```{exercise-end}
```
