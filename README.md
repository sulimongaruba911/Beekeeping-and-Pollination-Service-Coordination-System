# Beekeeping and Pollination Service Coordination System

A comprehensive blockchain-based system for coordinating beekeeping operations, pollination services, and environmental protection using Clarity smart contracts.

## Overview

This system provides a decentralized platform for managing:

- **Hive Health Monitoring**: Track hive conditions, disease prevention, and health metrics
- **Pollination Service Coordination**: Schedule and manage pollination services between beekeepers and farmers
- **Honey Production Tracking**: Monitor honey production, quality certification, and traceability
- **Environmental Impact Assessment**: Track and protect environmental factors affecting bee populations
- **Beekeeper Education**: Share best practices and educational resources within the community

## System Architecture

The system consists of five interconnected Clarity smart contracts:

### 1. Hive Management Contract (`hive-management.clar`)
- Register and manage beehives
- Track hive health metrics and disease status
- Monitor queen bee status and colony strength
- Record treatment applications and interventions

### 2. Pollination Service Contract (`pollination-service.clar`)
- Create and manage pollination service requests
- Match beekeepers with farmers needing pollination
- Track service completion and quality ratings
- Handle payment coordination for services

### 3. Honey Production Contract (`honey-production.clar`)
- Record honey harvests and production data
- Manage quality certifications and testing results
- Track honey from hive to market (traceability)
- Handle organic and specialty honey classifications

### 4. Environmental Impact Contract (`environmental-impact.clar`)
- Monitor environmental factors affecting bee health
- Track pesticide usage and exposure incidents
- Record habitat quality and forage availability
- Assess climate impact on bee populations

### 5. Education and Best Practices Contract (`education-practices.clar`)
- Share educational resources and best practices
- Track beekeeper certifications and training
- Manage community knowledge sharing
- Record research findings and recommendations

## Key Features

- **Decentralized Governance**: Community-driven decision making for system parameters
- **Quality Assurance**: Built-in certification and rating systems
- **Traceability**: Complete tracking from hive to consumer
- **Environmental Protection**: Monitoring and protection of bee habitats
- **Education Focus**: Continuous learning and best practice sharing

## Data Types and Structures

### Hive Data
- Hive ID, location coordinates, establishment date
- Colony strength, queen status, health metrics
- Disease history, treatment records
- Production capacity and seasonal patterns

### Pollination Services
- Service requests with crop type, acreage, timing
- Beekeeper availability and hive allocation
- Service completion verification and ratings
- Payment terms and completion status

### Honey Production
- Harvest records with quantity, quality metrics
- Testing results and certifications
- Processing and packaging information
- Market destination and pricing data

### Environmental Monitoring
- Weather patterns, forage availability
- Pesticide exposure incidents
- Habitat quality assessments
- Population health indicators

## Getting Started

1. Install dependencies: `npm install`
2. Run tests: `npm test`
3. Deploy contracts using Clarinet
4. Initialize system with admin functions

## Testing

The system includes comprehensive tests using Vitest covering:
- Contract deployment and initialization
- Core functionality for each contract
- Integration between contracts
- Error handling and edge cases
- Access control and permissions

## Contributing

Please read the PR-DETAILS.md file for contribution guidelines and development practices.

## License

This project is licensed under the MIT License.
