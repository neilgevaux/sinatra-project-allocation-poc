require 'sequel'

DB = Sequel.sqlite('data/app.db')

PROJECT_TITLES = [
  "Optimizing Distributed Consensus in Edge Computing Networks",
  "Automated Defect Detection in Semiconductor Manufacturing Using Computer Vision",
  "Analysis of Machine Learning Approaches to Early Disease Detection",
  "Evaluating Energy Efficiency in Modern Heterogeneous Computing Systems",
  "Scalable Graph Processing Frameworks for Social Network Analysis",
  "Design and Implementation of Low-Latency Quantum Circuit Simulators",
  "Predictive Modeling of Urban Microclimate Thermal Variations",
  "Secure Multi-Party Computation Protocols for Private Healthcare Data",
  "Autonomous Navigation Systems for Micro-Aerial Vehicles in Cluttered Environments",
  "Robustness of Deep Neural Networks Against Adversarial Perturbations",
  "Comparative Analysis of Microservice Architectures in Cloud Computing",
  "NLP Systems for Automated Extraction of Scientific Literature Entities",
  "Reinforcement Learning Applications in Real-Time Grid Load Balancing",
  "Fault-Tolerant Control Systems for Autonomous Marine Vessels",
  "Thermal Management in Next-Generation Lithium-Ion Battery Packs"
]

projects = DB[:projects].all

projects.each_with_index do |project, index|
  # Use exact title if within array length, otherwise sample randomly
  new_title = PROJECT_TITLES[index] || PROJECT_TITLES.sample

  DB[:projects].where(id: project[:id]).update(title: new_title)
end

puts "Updated #{projects.count} project titles with academic project names!"
