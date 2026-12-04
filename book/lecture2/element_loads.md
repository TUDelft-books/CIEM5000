# Element loads

As the matrix method is a discrete approach, nodal loads were treated with ease. However, what to do with continuous loads or loads which are not applied at the nodes?

::::::{topic} Learning objective
You'll look into how to model element loads using differential equations and conservation of work and how these are combined in the matrix formulation.
::::::

## Force-displacement relations using differential equations
As [before](../lecture1/single_element.md), we can derive the force-displacement relations of a single extension element. However, now let's include the loads, for example a continuous load $q$

```{figure} extensionelementq.svg
:name: extensionelementq
:align: center

Single extension element with distributed load $q$
```

The same approach is used as in [](../lecture1/recap.ipynb). This results in:

- $C_1 = \cB{\cfrac{q\ell}{2EA}}+\cfrac{u_2-u_1}{\ell}$
- $C_2 = u_1$

The continuous distributions for the displacement and section force can be evaluated too:
- $u(x) = \cB{\cfrac{q}{2EA}\left(\ell x - x^2\right)} + u_1\left(1-\cfrac{x}{\ell}\right) + u_2\cfrac{x}{\ell}$
- $N(x) = \cB{\cfrac{q}{2}\left(\ell-2x \right)} -\cfrac{EA}{\ell}u_1+\cfrac{EA}{\ell}u_2$

These are extended results in comparison to [before](../lecture1/single_element.md)

## Combine elements
As before, we can glue elements together by applying nodal equilibrium:

This leads to:
- $ F_1 = - N = \cfrac{EA}{\ell}u_1-\cfrac{EA}{\ell}u_2 \cB{ -\cfrac{q\ell}{2}}$
- $ F_2 = N = -\cfrac{EA}{\ell}u_1+\cfrac{EA}{\ell} u_2 \cB{-\cfrac{q\ell}{2}}$

or in matrix notation:

$$\cfrac{EA}{\ell}\begin{bmatrix} 1&-1\\-1&1 \end{bmatrix}\begin{bmatrix}u_1\\u_2\end{bmatrix} \cB{- \begin{bmatrix} \cfrac{q\ell}{2}\\ \cfrac{q\ell}{2}\end{bmatrix}}= \begin{bmatrix}F_1\\F_2\end{bmatrix}$$

Effectively, we converted the continuous load to an equivalent nodal load.

This influences the nodal equilibrium (in the global coordinate system) too:

$$\begin{align*} -\sum_e\mathbf{f}^e + \mathbf{f}_\text{nodal}& = \mathbf{0}\\
-\sum_e\left(\mathbf{K}^e\mathbf{u}^e \cA{-\mathbf{f}_\mathrm{eq}^e}\right) + \mathbf{f}_\mathrm{nodal}& = \mathbf{0}\\
\sum_e\mathbf{f}^e& = \mathbf{f}_\text{nodal} + \cA{\sum_e\mathbf{f}_\mathrm{eq}^e} \end{align*}$$

This means that we can calculate all the equivalent nodal loads separately and add them to the nodal loads. Please note that all these forces should be in the global coordinate system: $\cA{\mathbf{f}_\mathrm{eq}} = \mathbf{T}^\mathrm{T}\cB{\bar{\mathbf{f}}_\mathrm{eq}}$

## Point load
Let's consider another example in which the application of the differential equations are not trivial: we'll introduce a discontinuous force in the form of a point load halfway a bending element. This discontinuity can be modelled as two separate fields, each with their own differential equation, or using discontinuous function.

This leads to:

$$
\mathbf{f}_\mrm{eq}
	    =
	    \begin{bmatrix}
	      F^\mrm{eq}_1\\[10pt]
	      T^\mrm{eq}_1\\[10pt]
	      F^\mrm{eq}_2\\[10pt]
	      T^\mrm{eq}_2\\
	    \end{bmatrix}
	    =
	    \begin{bmatrix}
	      \cfrac{P}{2}     \\
	      -\cfrac{P\ell}{8}\\
	      \cfrac{P}{2}     \\
	      \cfrac{P\ell}{8} \\
	    \end{bmatrix}
$$

In the local coordinate system.

### Distributed load
The same can be done for a distributed load:

$$
\mathbf{f}_\mrm{eq}
	    =
	    \begin{bmatrix}
	      F^\mrm{eq}_1\\[10pt]
	      T^\mrm{eq}_1\\[10pt]
	      F^\mrm{eq}_2\\[10pt]
	      T^\mrm{eq}_2\\
	    \end{bmatrix}
	    =
	    \begin{bmatrix}
	      \cfrac{q\ell}{2}     \\
	      -\cfrac{q\ell^2}{12} \\
	      \cfrac{q\ell}{2}     \\
	      \cfrac{q\ell^2}{12}  \\
	    \end{bmatrix}
$$

## Example

Let us use what we have just learned on a simple example:

```{figure} twobarqdiri.svg
:name: twobarqdiri
:align: center
```

This example has the same two-element bar model as in [](../lecture1/directly.md), so the unconstrained stiffness matrix is unchanged:

$$
\begin{bmatrix}
	\cA{\cfrac{EA_1}{\ell_1}} & \cA{-\cfrac{EA_1}{\ell_1}} & 0\\
	\cA{-\cfrac{EA_1}{\ell_1}} & \cA{\cfrac{EA_1}{\ell_1}} + \cB{\cfrac{EA_2}{\ell_2}} & \cB{-\cfrac{EA_2}{\ell_2}}\\
	0 & \cB{-\cfrac{EA_2}{\ell_2}} & \cB{\cfrac{EA_2}{\ell_2}}\\
	  \end{bmatrix}
$$

Both supports will introduce a support reaction in the form of a Neumann boundary condition:

```{figure} assembly5_3.svg
:name: assembly5_3
:align: center
```

$$
	  \begin{bmatrix}
	\cA{\cfrac{EA_1}{\ell_1}} & \cA{-\cfrac{EA_1}{\ell_1}} & 0\\
	\cA{-\cfrac{EA_1}{\ell_1}} & \cA{\cfrac{EA_1}{\ell_1}} + \cB{\cfrac{EA_2}{\ell_2}} & \cB{-\cfrac{EA_2}{\ell_2}}\\
	0 & \cB{-\cfrac{EA_2}{\ell_2}} & \cB{\cfrac{EA_2}{\ell_2}}\\
	  \end{bmatrix}
	  \begin{bmatrix}
	u_1\\[12pt]u_2\\[12pt]u_3
	  \end{bmatrix}
	  =
	  \begin{bmatrix}
	H_1\\[12pt]0\\[12pt]H_3
	  \end{bmatrix}
$$

The distributed load can be added directly as equivalent load vector ${\mathbf{f}_\mathrm{eq}}$ to the global force vector as the local coordinate system aligns with the global coordinate system. Doing so for both elements leads to:

$$
	  \begin{bmatrix}
	\cA{\cfrac{EA_1}{\ell_1}} & \cA{-\cfrac{EA_1}{\ell_1}} & 0\\
	\cA{-\cfrac{EA_1}{\ell_1}} & \cA{\cfrac{EA_1}{\ell_1}} + \cB{\cfrac{EA_2}{\ell_2}} & \cB{-\cfrac{EA_2}{\ell_2}}\\
	0 & \cB{-\cfrac{EA_2}{\ell_2}} & \cB{\cfrac{EA_2}{\ell_2}}\\
	  \end{bmatrix}
	  \begin{bmatrix}
	u_1\\[12pt]u_2\\[12pt]u_3
	  \end{bmatrix}
	  =
	  \begin{bmatrix}
	H_1 \cA{ + \cfrac{q\ell_1}{2}}\\ \cA{\cfrac{q\ell_1}{2}} \cB{+ \cfrac{q\ell_2}{2}}\\H_3 \cB{ + \cfrac{q\ell_2}{2}}
	  \end{bmatrix}
$$