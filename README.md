# A lower bound for covering odd complete graphs by cycles

## Original statement

For every integer $k\ge 0$, any family of simple cycles covering all edges of the complete graph $K_{2k+1}$ has at least $k$ members.

## Source or original work

The discussion in the Garden post by fhavet gives this sharpness example without a separate historical attribution. Fuchs, Gellert and Heinrich discuss the degree bound for decompositions. Here the covering statement allows overlaps.

## Definitions and assumptions

A cover is a finite indexed family. Each edge belongs to at least one cycle. Cycles may overlap, and repetitions count toward the size of the family.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Decomposing an eulerian graph into cycles.

https://www.openproblemgarden.org/op/decomposing_an_eulerian_graph_into_cycles

Paper 6b2822cdcd5ecce90f91e539 / 4 / root

SHA-256: f07013b7a5aed2d1041194068912dace11eace2e5e0619a12c6faecdfe9403f6

Open Problem Garden 46584, Discussion, first sentence

This conjecture is tight because a complete graph on $ 2k+1 $ vertices cannot be covered by less than $ k $ cycles.
