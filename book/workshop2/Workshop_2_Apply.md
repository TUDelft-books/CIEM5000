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

# Apply

In this notebook you will solve a 2-element frame at the end of the notebook.

+++

Our matrix method implementation is now completely stored in a local package, consisting of three classes.

+++

```{custom_download_link} ./Workshop_2_Apply.md
:text: ".md:myst"
:replace_default: "False"
```

```{custom_download_link} https://github.com/CIEM5000-TU-Delft/assignments_2027
:text: "Repository practice assignments"
:replace_default: "False"
```


## Two-element frame

+++

```{figure} https://raw.githubusercontent.com/ibcmrocha/public/main/twoelemframe.png
:class: sticky-margin
:align: center
:width: 400
```


With:
- $EI = 1500$
- $EA = 1000$
- $q = 9$
- $L = 5$
- $\bar\varphi = 0.15$

```{exercise-start} Workshop 2 - Apply
:label: exercise_ws_2
:nonumber: true

The final example for the workshops is the two-element frame above. Here you should make use of all the new code you implemented:
    
- Set up the problem and compute a solution for `u_free`. Remember to consider the prescribed horizontal displacement $\bar{u}$ at the right end of the structure.
- Compute and plot bending moment lines for both elements (in the local and global coordinate systems)
- Compute reactions at both supports
```

```{code-cell} ipython3
:tags: [thebe-remove-input-init]

import matplotlib as plt
import numpy as np
sys.path.insert(1, '/matrixmethod_solution')
import matrixmethod_solution as mm
%config InlineBackend.figure_formats = ['svg']
```

```{code-cell} ipython3
:tags: [remove-cell]

import matplotlib as plt
import numpy as np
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
#YOUR CODE HERE
```

```{code-cell} ipython3
for elem in elems:
    u_elem = con.full_disp(#YOUR CODE HERE)[#YOUR CODE HERE.global_dofs()]
    elem.plot_displaced #YOUR CODE HERE
```

```{exercise-end}
```

::::::{hint}
:class: dropdown

For the given parameter values, if your implementation is fully correct, you should get the following nodal displacements and support reactions:

$$
\mathbf{u}_\mathrm{free} = \left[-0.09274451, -0.13310939,  0.51159348, -0.01644455\right]
$$

$$
\mathbf{f}_\mathrm{cons} = \left[27.35024439, -63.82451092,  17.64975561, -71.17548908, -36.75489076\right]
$$

You should also get the following moment lines for the two elements:

- in local coordinate system:
![](https://raw.githubusercontent.com/ibcmrocha/public/main/moments_local.svg)

- in global coordinate system:
![](https://raw.githubusercontent.com/ibcmrocha/public/main/moments_global.svg)

And the following displacements:
- in local coordinate system:
![](https://raw.githubusercontent.com/ibcmrocha/public/main/displacements_local.svg)

- in global coordinate system:
![](https://raw.githubusercontent.com/ibcmrocha/public/main/displacements_global.svg)
::::::

+++

```{exercise-start} 2
:label: exercise_ws_2_2
:nonumber: true

You've now implemented the matrix method yourself! However, there are many implementations out there. Therefore, let's try another package which you'll use during the next weeks when using the matrix method for dynamics: [PyDynSM](https://github.com/rensTUD/PyDynSM).

Install it with `pip install pydynsm` if it is not already available in your Python environment. The solution follows the same steps as the matrix-method solution above, using the notation of the [PyDynSM example](https://github.com/rensTUD/PyDynSM/blob/master/examples/Examples_functionality.py).

PyDynSM is a frequency-domain solver and requires an angular frequency `omega_f`. The small nonzero frequency below approximates the static response; it is not an exact static analysis. The exercise does not specify density or section modulus, so the `rho` and `Wb` values below are placeholders; use physical values for a dynamic or stress analysis.

```


```{exercise-end}
```

```{solution-start} exercise_ws_2_2
:class: dropdown
```

```{code-cell} ipython3
:tags: [thebe-remove-input-init]

!pip install pydynsm
import matplotlib.pyplot as plt
import numpy as np
import pydynsm as PDM
%config InlineBackend.figure_formats = ['svg']
```

```{code-cell} ipython3
:tags: [disable-execution-cell]

import numpy as np
import matplotlib.pyplot as plt
import pydynsm as PDM
%config InlineBackend.figure_formats = ['svg']
```

```{code-cell} ipython3
:tags: [thebe-init]

Assembler = PDM.Assembler
s1 = Assembler('1D EB')
```

```{code-cell} ipython3
:tags: [thebe-init]

EI = 1500
EA = 1000
q = 9
L = 5
phibar = 0.15

E = 1000
A = EA / E
Ib = EI / E
rho = 1.0
Wb = 1.0
omega_f = 0.01
```

```{code-cell} ipython3
:tags: [thebe-init]

nodes = [
    s1.CreateNode(0, 0),
    s1.CreateNode(L, -L),
    s1.CreateNode(2*L, 0),
]

elems = [
    s1.CreateElement([nodes[0], nodes[1]]),
    s1.CreateElement([nodes[1], nodes[2]]),
]

for elem in elems:
    elem.SetSection('Rod', {'E': E, 'A': A, 'rho': rho})
    elem.SetSection('EulerBernoulli Beam', {'E': E, 'A': A, 'rho': rho, 'Ib': Ib, 'Wb': Wb})
```

```{code-cell} ipython3
:tags: [thebe-init]

s1.PlotStructure(plot_elements=True)
```

```{code-cell} ipython3
:tags: [thebe-init]

nodes[0].fix_node('x', 'z')
nodes[2].fix_node('x', 'z')
nodes[2].prescribe_node(phi_y=phibar)
```

```{code-cell} ipython3
:tags: [thebe-init]

elems[0].AddDistributedLoad(z=q)
elems[1].AddDistributedLoad(z=2*q)
```

```{code-cell} ipython3
:tags: [thebe-init]

s1.run_connectivity()
```

```{code-cell} ipython3
:tags: [thebe-init]

K_global = s1.GlobalStiffness(omega_f)
F_global = s1.GlobalForce(omega_f)
```

```{code-cell} ipython3
:tags: [thebe-init]

Kc_global = s1.GlobalConstrainedStiffness(omega_f)
Fc_global = s1.GlobalConstrainedForce(omega_f)
```

```{code-cell} ipython3
:tags: [thebe-init]

u_free = s1.SolveUfree(Kc_global, Fc_global)
print('Free displacements:', u_free)
```

```{code-cell} ipython3
:tags: [thebe-init]

f_supp = s1.SupportReactions(K_global, u_free, F_global)
print('Support reactions:', f_supp)
```

```{code-cell} ipython3
:tags: [thebe-init]

u_elem = s1.FullDisplacement(u_free)
local_displacements = s1.ElementDisplacements(u_elem, omega_f, num_points=51, local_axes=True)

for elem in elems:
    x = np.linspace(0, elem.L, 51)
    u, w = local_displacements[elem.id][:2].real
    plt.plot(x + u, w, label=f'Element {elem.id}')
    plt.plot([0, elem.L], [0, 0], color='grey', alpha=0.3)
plt.xlabel('Local x')
plt.ylabel('Local z')
plt.title('Displaced elements (local coordinates)')
plt.gca().invert_yaxis()
plt.legend()
plt.show()
```

```{code-cell} ipython3
:tags: [thebe-init]

displacements = s1.ElementDisplacements(u_elem, omega_f, num_points=51)
s1.PlotElementDisplacements(displacements, scale=1.0)
```

```{code-cell} ipython3
:tags: [thebe-init]

forces = s1.ElementForces(u_elem, omega_f, num_points=51)
for elem in elems:
    s1.StructurePlotter.plot_element_moment(elem, forces)
```

```{code-cell} ipython3
:tags: [thebe-init]

s1.PlotMoments(forces, scale=0.05)
```

```{solution-end}
```
