from graphviz import Digraph

# Create Digraph
dot = Digraph(comment="Test Migration Flowchart", format="png")

# Define nodes
dot.node("A", "Identify Selenium3 Test", shape="box")
dot.node("B", "Evaluate Priority", shape="diamond")
dot.node("C", "Check for Consolidation Opportunities", shape="box")
dot.node("D", "Consider Unit/Integration Alternative", shape="box")
dot.node("E", "Design Playwright Implementation", shape="box")
dot.node("F", "Business Value?", shape="diamond")
dot.node("G", "Skip Migration", shape="box")
dot.node("H", "Implement with Page Objects", shape="box")
dot.node("I", "Add to CI Pipeline", shape="box")
dot.node("J", "Validate Functional Equivalence", shape="box")
dot.node("K", "Mark Selenium3 Test for Decommission", shape="box")

# Define edges
dot.edge("A", "B")
dot.edge("B", "C", label="P0/P1")
dot.edge("B", "D", label="P2")
dot.edge("C", "E")
dot.edge("D", "F")
dot.edge("F", "C", label="High")
dot.edge("F", "G", label="Low")
dot.edge("E", "H")
dot.edge("H", "I")
dot.edge("I", "J")
dot.edge("J", "K")

# Save and render
output_path = "/mnt/data/test_migration_flowchart"
dot.render(output_path, cleanup=True)

output_path + ".png"

