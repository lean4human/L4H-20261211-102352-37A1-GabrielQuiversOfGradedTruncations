# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does ungraded isomorphism preserve the Gabriel quivers of graded truncations?

## Original statement

    Let $k$ be any algebraically closed field, and let $A_\bullet$ and $B_\bullet$ be any two locally finite standard graded $k$-algebras. If $A$ and $B$ are isomorphic as $k$-algebras after forgetting the gradings, must the finite-dimensional algebras $A/(A_+)^2$ and $B/(B_+)^2$ have isomorphic Gabriel quivers?

## Source or original work

    Darius Dramburg, Isomorphisms of graded semiconnected algebras, arXiv preprint, first version, Question Six dot Five in Section Six, printed page ten.

## Definitions and assumptions

    The gradings are indexed by $\mathbb Z$. Standard graded means that $A$ is generated as a $k$-algebra by $A_0\cup A_1$, and likewise for $B$. This implies that the negative graded pieces vanish. Local finiteness means that $\dim_k A_i$ and $\dim_k B_i$ are finite for every $i\in\mathbb Z$. The positive-degree ideals are $A_+=\bigoplus_{i>0} A_i$ and $B_+=\bigoplus_{i>0} B_i$. Their squares are the sums of the pieces in degrees at least two. The degree-zero algebras need not be semisimple.
    
    For a finite-dimensional $k$-algebra $R$, the vertices of its Gabriel quiver are the isomorphism classes of simple left $R$-modules. The number of arrows from the class of $S$ to the class of $T$ is $\dim_k\operatorname{Ext}^1_R(S,T)$. A quiver isomorphism preserves all these directed arrow multiplicities, including loops.
